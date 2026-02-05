//
//  CuisineViewModel.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//


import Foundation
import SwiftUI
import Observation

@Observable
class CuisineViewModel {
    var foodTrucks: [FoodTruck] = []
    let cuisineType: CuisineType
    
    init(cuisineType: CuisineType) {
        self.cuisineType = cuisineType
        filterFoodTrucksByCuisine()
    }
    
    private func filterFoodTrucksByCuisine() {
        self.foodTrucks = FoodTruck.foodTrucks.filter { $0.cuisineType == self.cuisineType }
    }
}

