//
//  MapViewModel.swift
//  campusgrub
//
//  Created by user268994 on 4/23/25.
//
import Foundation
import SwiftUI
import Observation

@Observable
class MapViewModel {
    var foodTrucks: [FoodTruck] = FoodTruck.foodTrucks
    var filterBy: CuisineType?
    
    init(filterBy: CuisineType?) {
        self.filterBy = filterBy
    }
    
    init() {
        self.filterBy = nil
    }
    
    func filterFoodTrucksByCuisine() {
        if let selected = filterBy {
            self.foodTrucks = FoodTruck.foodTrucks.filter { $0.cuisineType == selected }
        } else {
            self.foodTrucks = FoodTruck.foodTrucks
        }
    }
    
}
