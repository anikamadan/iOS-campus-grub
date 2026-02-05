//
//  FoodTypeViewModel.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//

import Foundation
import SwiftUI
import Observation

@Observable
class FoodTypeViewModel {
    
    var foods: [Food] = []
    let foodType: FoodType
    let foodTruck: FoodTruck
    
    init(foodType: FoodType, foodTruck: FoodTruck) {
        self.foodType = foodType
        self.foodTruck = foodTruck
        
        filterMenuByFoodType()
    }
    
    // create a "sub menu" by filtering out the food type we want.
    // ex: American store 1's "entree"
    private func filterMenuByFoodType() {
        let menu = getFoodTruckMenu(for: foodTruck)
        self.foods = menu.filter { $0.foodType == foodType }
    }
    
    // Get the full truck menu by looking through food truck name
    // ex: American 1 -> American Store 1's [Food]
    private func getFoodTruckMenu(for foodTruck: FoodTruck) -> [Food] {
        switch foodTruck.name {
        case "Halal Gyro Cart":
            return Food.halalGyroCart
        case "New York Famous Gyro":
            return Food.NYFamousGyro
        case "Smoothie Truck Near Weitzman":
            return Food.smoothieTruck
        case "Halal Cart Near Weitzman":
            return Food.WeitzmanHalalCart
        case "Vietnamese Food Truck near DRL":
            return Food.VietDRL
        case "Lyn's Breakfast & Lunch":
            return Food.LynBreakfast
        case "Cheesesteak Food Truck Near Riepe":
            return Food.RiepeCheesesteak
        case "NY Gyro":
            return Food.NYGyro
        case "Eagles Express":
            return Food.eaglesExpress
        case "Street Tacos":
            return Food.streetTacos
        case "New York Halal Gyros":
            return Food.NyHalalGyro
        case "Mexi Cali":
            return Food.mexiCali
        case "Crispy Mexican Food":
            return Food.crispyMexican
        case "Liam's Kitchen Daka":
            return Food.liamKitchen
        case "Don Memo Tacos":
            return Food.donMemoTacos
        case "UPenn Gyro":
            return Food.UPennGyro
        case "Caribbean Feast Restaurant Jamaican Dishes":
            return Food.CaribbeanFeast
        case "Korean Food - Picnic Cupbap":
            return Food.KoreanPicnic
        case "Penn Halal Gyro":
            return Food.PennHalal
        case "George's Lunch Truck":
            return Food.GeorgesLunchTruck
        case "Breakfast and Lunch Foodtruck":
            return Food.BreakfastLunch
        case "King's Halal Fry":
            return Food.KingsHalalFry
        case "Kim's Oriental Food":
            return Food.KimsFoodTruck
        default:
            return Food.invalidStore
        }
    }
}
