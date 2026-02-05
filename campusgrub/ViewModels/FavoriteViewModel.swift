//
//  FavoriteViewModel.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//

import Foundation
import Observation


// TODO: Add file system so favorites can be stored after exist.
@Observable
class FavoriteViewModel {
    private var favoriteFoodTrucks: [FoodTruck] = []
    
    // File management
    private let fileManager = FileManager.default
    private let favoritesFileName = "favorites.json"
    
    init(favoriteFoodTrucks : [FoodTruck] = []) {
        loadFavorites()
    }
    
    func toggleFavorite(foodTruck: FoodTruck) {
        if isFavorited(foodTruck: foodTruck) {
            removeFavorite(foodTruck: foodTruck)
        } else {
            addFavorite(foodTruck: foodTruck)
        }
    }
    
    func isFavorited(foodTruck: FoodTruck) -> Bool {
        return favoriteFoodTrucks.contains(where: {$0.id == foodTruck.id})
    }
    
    private func addFavorite(foodTruck: FoodTruck) {
        favoriteFoodTrucks.append(foodTruck)
        saveFavorites()
    }
    
    private func removeFavorite(foodTruck: FoodTruck) {
        favoriteFoodTrucks.removeAll(where: {$0.id == foodTruck.id})
        saveFavorites()
    }
    
    var favoriteFoodTrucksArray: [FoodTruck] {
        return favoriteFoodTrucks
    }
    
    private var documentsDirectory: URL {
        fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
    }

    private var favoritesFileURL: URL {
        documentsDirectory.appendingPathComponent(favoritesFileName)
    }
    
    private func saveFavorites() {
        do {
            let encoder = JSONEncoder()
            let data = try encoder.encode(favoriteFoodTrucks)
            try data.write(to: favoritesFileURL)
        } catch {
            print("Error saving favorites")
        }
    }
    
    private func loadFavorites() {
        guard fileManager.fileExists(atPath: favoritesFileURL.path) else {
            return
        }
        
        do {
            let data = try Data(contentsOf: favoritesFileURL)
            let decoder = JSONDecoder()
            favoriteFoodTrucks = try decoder.decode([FoodTruck].self, from: data)
        } catch {
            print("Error loading favorites: \(error.localizedDescription)")
            // if loading fails, start with empty favorites
            favoriteFoodTrucks = []
        }
    }
}
