//
//  Food.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//
//  This is where we will be adding food items
//


import Foundation
struct Food {
    var name : String
    var price : Double?
    var foodType: FoodType
    var imageName: String? //optional
    
    // List for foods -- these should be unique for each food truck
    static let invalidStore : [Food] = []
}

// Add to your existing FoodType enum if needed
enum FoodType: String, CaseIterable {
    case Rice
    case Combo
    case Gyro
    case Sandwiches
    case Salad
    case Platter
    case Drink
    case Smoothie
    case BreakfastSandwich
    case LunchSandwich
    case RicePlatter
    case Noodles
    case Specials
    case Breakfast
    case Beef
    case Chicken
    case Beverages
    case Others
    case Lunch
    case ColdSandwiches
    case Baskets
    case SpecialtyBurritos
    case RegularBurritos
    case Tacos
    case Quesadillas
    case Enchiladas
    case EggBurritos
    case ClassicBurritos
    case VegetarianBurritos
    case BurritoBowls
    case SpecialtyItems
    case TacoPlatter
    case RiceBowl
    case SoupAppetizer
    case DailySpecial
    case FriedRice
    case Drinks
    case RegularBurrito
    case BreakfastBurrito
    case RegularTaco
    case SpecialtyTaco
    case BreakfastTaco
    case Torta
    case Sides
    case ProteinChoices
    case GrilledSandwiches
    case Burgers
    case Steaks
    case SpecialCombo
    case Vegetarian
    case Appetizers
    case Soup
    case Special
    case Fish
    case Teriyaki
    case Mongolia
    case SpecialTofu
    
    
    var displayName: String {
        switch self {
        case .Rice: return "Rice"
        case .Combo: return "Combo"
        case .Gyro: return "Gyro"
        case .Salad: return "Salad"
        case .Platter: return "Platter"
        case .Drink: return "Drink"
        case .Smoothie: return "Smoothie"
        case .Sandwiches: return "Sandwiches/Hoagies"
        case .BreakfastSandwich: return "Breakfast Sandwiches"
        case .LunchSandwich: return "Lunch Sandwiches"
        case .RicePlatter: return "Rice Platter"
        case .Noodles: return "Noodles"
        case .Specials: return "Specials"
        case .Breakfast: return "Breakfast"
        case .Beef: return "Beef"
        case .Chicken: return "Chicken"
        case .Beverages: return "Beverages"
        case .Others: return "Additional Items"
        case .Lunch: return "Lunch"
        case .ColdSandwiches: return "Cold Sandwiches"
        case .Baskets: return "Baskets w/Fries or Rice"
        case .SpecialtyBurritos: return "Specialty Burritos"
        case .RegularBurritos: return "Burritos"
        case .Tacos: return "Tacos"
        case .Quesadillas: return "Quesadillas"
        case .Enchiladas: return "Enchiladas"
        case .EggBurritos: return "Egg Burritos"
        case .ClassicBurritos: return "Classic Burritos"
        case .VegetarianBurritos: return "Vegetarian Burritos"
        case .BurritoBowls: return "Burrito Bowls"
        case .SpecialtyItems: return "Specialty Items"
        case .TacoPlatter: return "Grilled Flat Tacos Platter"
        case .RiceBowl: return "Rice Bowl"
        case .SoupAppetizer: return "Soup & Appetizer"
        case .DailySpecial: return "Daily Special"
        case .FriedRice: return "Fried Rice"
        case .Drinks: return "Drinks"
        case .RegularBurrito: return "Burritos"
        case .BreakfastBurrito: return "Breakfast Burritos"
        case .RegularTaco: return "Tacos"
        case .SpecialtyTaco: return "Specialty Tacos"
        case .BreakfastTaco: return "Breakfast Tacos"
        case .Torta: return "Tortas"
        case .Sides: return "Sides"
        case .ProteinChoices: return "Protein Choices"
        case .GrilledSandwiches: return "Grilled Sandwiches"
        case .Burgers: return "Quarter Pound Burgers"
        case .Steaks: return "Steaks"
        case .SpecialCombo: return "Special Combo"
        case .Vegetarian: return "Vegetarian"
        case .Appetizers: return "Appetizers"
        case .Soup: return "Soup"
        case .Special: return "Our Special"
        case .Fish: return "Fish"
        case .Teriyaki: return "Teriyaki"
        case .Mongolia: return "Mongolia"
        case .SpecialTofu: return "Chef's Special Tofu"
        }
    }
}

extension Food {
    static let halalGyroCart : [Food] = [
        // Rice
        Food(name: "Chicken Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Lamb Over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Tilapia Fish Over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Falafel Over Rice", price: 8.00, foodType: FoodType.Rice),
        
        // Combo
        Food(name: "Combination", price: 8.00, foodType: FoodType.Combo),
        
        // Gyro
        Food(name: "Chicken Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Lamb Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Combo Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Tilapia Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Falafel Gyro", price: 7.00, foodType: FoodType.Gyro),
        
        // Salad
        Food(name: "Chicken Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Lamb Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Combo Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Falafel Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Tilapia Fish Salad", price: 8.00, foodType: FoodType.Salad),
    ]
    
    
    static let NYFamousGyro : [Food] = [
        Food(name: "Chicken Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Lamb Over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Falafel Over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Combo Over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Fish Over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Shrimp Over Rice", price: 9.00, foodType: FoodType.Rice),
        
        // Combo
        Food(name: "Chicken Shrimp Over Rice", price: 8.00, foodType: FoodType.Combo),
        Food(name: "Lamb Shrimp Over Rice", price: 8.00, foodType: FoodType.Combo),
        Food(name: "Fish Shrimp Over Rice", price: 8.00, foodType: FoodType.Combo),
        Food(name: "Falafel Shrimp Over Rice", price: 8.00, foodType: FoodType.Combo),
        
        // Gyros
        Food(name: "Chicken Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Lamb Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Combo Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Falafel Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Fish Gyro", price: 7.00, foodType: FoodType.Gyro),
        
        // Salad
        Food(name: "Shrimp Salad", price: 9.00, foodType: FoodType.Salad),
        Food(name: "Chicken Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Combo Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Fish Salad", price: 8.00, foodType: FoodType.Salad),
    ]
    
    static let smoothieTruck: [Food] = [
        // Size
        Food(name: "Small Smoothie (16oz)", price: 4.00, foodType: FoodType.Others),
        Food(name: "Medum Smoothie (20oz)", price: 5.00, foodType: FoodType.Others),
        Food(name: "Large Smoothie (24oz)", price: 6.00, foodType: FoodType.Others),
        
        // Smoothies
        Food(name: "Strawberry & Banana", foodType: FoodType.Smoothie),
        Food(name: "Strawberry, Blueberry & Banana", foodType: FoodType.Smoothie),
        Food(name: "Strawberry & Pineapple", foodType: FoodType.Smoothie),
        Food(name: "Mango, Strawberry, Pineapple", foodType: FoodType.Smoothie),
        Food(name: "Kiwi & Strawberry", foodType: FoodType.Smoothie),
        Food(name: "Kiwi & Mango", foodType: FoodType.Smoothie),
        Food(name: "Kiwi & Pineapple", foodType: FoodType.Smoothie),
        Food(name: "Kiwi, Strawberry, Mango", foodType: FoodType.Smoothie),
        Food(name: "Pina Conlada", foodType: FoodType.Smoothie),
        Food(name: "Pina Colada Berry", foodType: FoodType.Smoothie),
        Food(name: "Strawberry Pina Colada", foodType: FoodType.Smoothie),
        Food(name: "Mango Colada", foodType: FoodType.Smoothie),        
    ]
    
    static let WeitzmanHalalCart: [Food] = [
        // Rice
        Food(name: "Chicken over Rice", foodType: FoodType.Rice),
        Food(name: "Lamb over Rice", foodType: FoodType.Rice),
        Food(name: "Fish over Rice", foodType: FoodType.Rice),
        Food(name: "Falafel over Rice", foodType: FoodType.Rice),
        Food(name: "Veggie over Rice", foodType: FoodType.Rice),
        Food(name: "Chicken over Rice", foodType: FoodType.Rice),
        
        // Combo
        Food(name: "Chicken & Lamb over Rice", foodType: FoodType.Combo),
        Food(name: "Chicken & Fish over Rice", foodType: FoodType.Combo),
        Food(name: "Lamb & Falafel over Rice", foodType: FoodType.Combo),
        Food(name: "Chicken & Falafel over Rice", foodType: FoodType.Combo),
        
        // Salad
        Food(name: "Chicken Salad", foodType: FoodType.Salad),
        Food(name: "Lamb Salad", foodType: FoodType.Salad),
        Food(name: "Chicken & Lamb Salad", foodType: FoodType.Salad),
        Food(name: "Fish Salad", foodType: FoodType.Salad),
        Food(name: "Falafel Salad", foodType: FoodType.Salad),
        Food(name: "Chicken Salad", foodType: FoodType.Salad),
        
        // Sandwhices
        Food(name: "Chiken on Pita", foodType: FoodType.Sandwiches),
        Food(name: "Lamb Gyro on Pita", foodType: FoodType.Sandwiches),
        Food(name: "Chiken & Lamb on Pita", foodType: FoodType.Sandwiches),
        Food(name: "Falafel Sandwich", foodType: FoodType.Sandwiches),
        Food(name: "Fish Sandwich", foodType: FoodType.Sandwiches),
    ]
    
    static let VietDRL: [Food] = [
        // Breakfast Sandwiches
        Food(name: "Egg & Cheese", price: 4.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Bacon, Egg & Cheese", price: 5.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Sausage, Egg & Cheese", price: 5.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Turkey Sausage, Egg & Cheese", price: 5.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Turkey Bacon, Egg & Cheese", price: 5.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Hot / Mild Sausage, Egg & Cheese", price: 5.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Pork Roll, Egg & Cheese", price: 5.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "BLT", price: 5.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Chicken Teriyaki, Egg & Cheese", price: 6.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Beef Bulgogi, Egg & Cheese", price: 6.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Scrapple, Egg & Cheese", price: 5.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Hashbrown (2 pcs.)", price: 3.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Hot/Mild Sausage", price: 3.00, foodType: FoodType.BreakfastSandwich),
        Food(name: "Grilled Hot Dog", price: 2.00, foodType: FoodType.BreakfastSandwich),
        
        // Lunch Sandwiches
        Food(name: "Chicken Teriyaki (w/ onions & mushrooms)", price: 7.00, foodType: FoodType.LunchSandwich),
        Food(name: "Beef Bulgogi (w/ onions & mushrooms)", price: 8.00, foodType: FoodType.LunchSandwich),
        Food(name: "Banh Mi (w/ pickled carrots, cucumbers & cilantro)", price: 8.00, foodType: FoodType.LunchSandwich),
        Food(name: "Philly Cheesesteak (w/ onions & mushrooms)", price: 8.00, foodType: FoodType.LunchSandwich),
        Food(name: "Pork Roll (w/ lettuce, tomato, pickles)", price: 7.00, foodType: FoodType.LunchSandwich),
        Food(name: "Cheeseburger", price: 6.00, foodType: FoodType.LunchSandwich),
        
        // Rice Platter
        Food(name: "Chicken Teriyaki (w/ mixed veggies)", price: 9.00, foodType: FoodType.RicePlatter),
        Food(name: "Beef Teriyaki (w/ mixed veggies)", price: 9.00, foodType: FoodType.RicePlatter),
        Food(name: "Shrimp Teriyaki (w/ mixed veggies)", price: 9.00, foodType: FoodType.RicePlatter),
        Food(name: "Salmon Teriyaki (w/ mixed veggies)", price: 10.00, foodType: FoodType.RicePlatter),
        Food(name: "Tofu Teriyaki (w/ mixed veggies)", price: 8.00, foodType: FoodType.RicePlatter),
        Food(name: "Shrimp & Chicken Teriyaki (w/ mixed veggies)", price: 10.00, foodType: FoodType.RicePlatter),
        Food(name: "Beef Bulgogi (w/ onions & mushrooms)", price: 9.00, foodType: FoodType.RicePlatter),
        Food(name: "Unagi Don (Eel) (w/ mixed veggies)", price: 11.00, foodType: FoodType.RicePlatter),
        Food(name: "Sesame Chicken (w/ onions & green pepper)", price: 9.00, foodType: FoodType.RicePlatter),
        Food(name: "Bourbon Chicken (w/ lettuce salad)", price: 9.00, foodType: FoodType.RicePlatter),
        
        // Noodles
        Food(name: "Shrimp Lo Mein (w/ mixed veggies)", price: 10.00, foodType: FoodType.Noodles),
        Food(name: "Chicken Lo Mein (w/ mixed veggies)", price: 10.00, foodType: FoodType.Noodles),
        Food(name: "Shrimp & Chicken Lo Mein (w/ mixed veggies)", price: 11.00, foodType: FoodType.Noodles),
        Food(name: "Sesame Chicken Lo Mein (w/ mixed veggies)", price: 10.00, foodType: FoodType.Noodles),
        Food(name: "Beef Bulgogi Lo Mein (w/ mixed veggies)", price: 11.00, foodType: FoodType.Noodles),
        
        // Specials
        Food(name: "Beef Rendang (Mon - Thurs)", price: 10.00, foodType: FoodType.Specials),
        Food(name: "Nasi Lemak (Fri)", price: 10.00, foodType: FoodType.Specials),
        
        // Drinks
        Food(name: "Bottled Water", price: 1.00, foodType: FoodType.Drink),
        Food(name: "Canned Soda", price: 1.25, foodType: FoodType.Drink),
        Food(name: "Bottled Juice/Soda", price: 2.50, foodType: FoodType.Drink)
    ]
    
    static let LynBreakfast: [Food] = [
        // Breakfast Items
        Food(name: "Egg & Cheese", price: 5.00, foodType: FoodType.Breakfast),
        Food(name: "Egg White & Cheese (3 Eggs)", price: 5.50, foodType: FoodType.Breakfast),
        Food(name: "Egg & Cheese w/ Vegetable", price: 6.00, foodType: FoodType.Breakfast),
        Food(name: "Egg & Cheese w/ Spinach", price: 6.00, foodType: FoodType.Breakfast),
        Food(name: "Bacon Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Pork Sausage Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Ham Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Pork Scrapple Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Pork Roll Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Turkey Bacon Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Turkey Sausage Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Western Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Steak Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Beef Hot or Mild Sausage Egg & Ch", price: 8.00, foodType: FoodType.Breakfast),
        Food(name: "BLT Pork Bacon or Turkey Bacon Short Roll", price: 6.00, foodType: FoodType.Breakfast),
        Food(name: "BLT Pork Bacon or Turkey Bacon Long Roll", price: 8.00, foodType: FoodType.Breakfast),
        Food(name: "Grilled Muffin w/ Butter", price: 2.50, foodType: FoodType.Breakfast),
        Food(name: "Grilled Bagel w/ Butter", price: 2.00, foodType: FoodType.Breakfast),
        Food(name: "Grilled Bagel w/ Cream Cheese", price: 2.50, foodType: FoodType.Breakfast),
        Food(name: "Hash Browns each", price: 1.00, foodType: FoodType.Breakfast),
        
        // Beef Items
        Food(name: "Hot Dog", price: 1.75, foodType: FoodType.Beef),
        Food(name: "Hot Dog w/ Cheese", price: 2.00, foodType: FoodType.Beef),
        Food(name: "Mild or Hot Sausage", price: 5.00, foodType: FoodType.Beef),
        Food(name: "Mild or Hot Sausage w/ Cheese", price: 5.50, foodType: FoodType.Beef),
        Food(name: "Hamburger", price: 5.00, foodType: FoodType.Beef),
        Food(name: "Cheeseburger", price: 5.50, foodType: FoodType.Beef),
        Food(name: "Double Cheeseburger", price: 7.00, foodType: FoodType.Beef),
        Food(name: "Plain steak", price: 7.50, foodType: FoodType.Beef),
        Food(name: "Cheese Steak", price: 8.00, foodType: FoodType.Beef),
        Food(name: "Cheese Steak with Lettuce & Tomato", price: 8.50, foodType: FoodType.Beef),
        Food(name: "Cheese Steak with Mushroom", price: 8.50, foodType: FoodType.Beef),
        Food(name: "Cheese Steak Special (L/T, Mushroom, Onion, SW Pepper)", price: 9.00, foodType: FoodType.Beef),
        Food(name: "Pizza Steak w/ Cheese", price: 8.00, foodType: FoodType.Beef),
        Food(name: "Cheese Steak Wrap", price: 7.50, foodType: FoodType.Beef),
        Food(name: "Meatball", price: 7.00, foodType: FoodType.Beef),
        Food(name: "Meatball w/ Additional Cheese", price: 7.50, foodType: FoodType.Beef),
        
        // Chicken Items
        Food(name: "Grilled Chicken", price: 7.50, foodType: FoodType.Chicken),
        Food(name: "Grilled Chicken w/ Cheese", price: 8.00, foodType: FoodType.Chicken),
        Food(name: "Grilled Chicken with Lettuce & Tomato", price: 8.50, foodType: FoodType.Chicken),
        Food(name: "Grilled Chicken with Mushroom", price: 8.50, foodType: FoodType.Chicken),
        Food(name: "Grilled Chicken Cheese Special (L/T, Mushroom, Onion, SW Pepper)", price: 9.00, foodType: FoodType.Chicken),
        Food(name: "Grilled Chicken Pizza w/ Cheese", price: 8.00, foodType: FoodType.Chicken),
        Food(name: "Grilled Chicken Pita", price: 7.00, foodType: FoodType.Chicken),
        Food(name: "Grilled Chicken Wrap", price: 7.50, foodType: FoodType.Chicken),
        
        // Beverages & Snack
        Food(name: "Coffee (10 oz)", price: 1.00, foodType: FoodType.Beverages),
        Food(name: "Coffee (16 oz)", price: 1.50, foodType: FoodType.Beverages),
        Food(name: "Tea (10 oz)", price: 1.00, foodType: FoodType.Beverages),
        Food(name: "Tea (16 oz)", price: 1.50, foodType: FoodType.Beverages),
        Food(name: "Bottled Soda", price: 3.00, foodType: FoodType.Beverages),
        Food(name: "Can", price: 1.50, foodType: FoodType.Beverages),
        Food(name: "Water", price: 1.50, foodType: FoodType.Beverages),
        Food(name: "Chips", price: 0.75, foodType: FoodType.Beverages),
        
        // Others
        Food(name: "Eggplant Spinach Parm (Short Roll)", price: 6.00, foodType: FoodType.Others),
        Food(name: "Eggplant Spinach Parm (Long Roll)", price: 7.50, foodType: FoodType.Others),
        Food(name: "Eggplant Spinach Parm Pita", price: 6.00, foodType: FoodType.Others),
        Food(name: "Kielbasa Sausage (Short Roll)", price: 5.50, foodType: FoodType.Others),
        Food(name: "Kielbasa Sausage (Long Roll)", price: 7.00, foodType: FoodType.Others),
        Food(name: "Kielbasa Sausage Works", price: 7.50, foodType: FoodType.Others),
        Food(name: "Additional Cheese", price: 0.50, foodType: FoodType.Others),
        Food(name: "Extra Egg", price: 1.00, foodType: FoodType.Others)
    ]
    
    static let RiepeCheesesteak: [Food] = [
        // Breakfast
        Food(name: "Egg & Cheese", price: 5.00, foodType: FoodType.Breakfast),
        Food(name: "Turkey Bacon Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Ham Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Pork Roll Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Pork Scrapple Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Bacon Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Grilled Chicken Egg & Cheese", price: 8.00, foodType: FoodType.Breakfast),
        Food(name: "Mixed Veggies Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Mushroom, Spinach, Egg & Cheese", price: 7.00, foodType: FoodType.Breakfast),
        Food(name: "Hot or Mild Sausage Link Egg & Cheese", price: 8.00, foodType: FoodType.Breakfast),
        Food(name: "Kielbasa, Egg & Cheese", price: 9.00, foodType: FoodType.Breakfast),
        Food(name: "Italian Sausage Egg & Cheese", price: 9.00, foodType: FoodType.Breakfast),
        Food(name: "Steak Egg & Cheese", price: 9.00, foodType: FoodType.Breakfast),
        Food(name: "Steak Bacon Egg & Cheese", price: 10.00, foodType: FoodType.Breakfast),
        Food(name: "Bagel with Butter or Cream Cheese", price: 3.00, foodType: FoodType.Breakfast),
        Food(name: "BLT", price: 5.00, foodType: FoodType.Breakfast),
        
        // Beverages
        Food(name: "Hot Coffee or Tea", price: 2.00, foodType: FoodType.Beverages),
        Food(name: "Hot Chocolate", price: 2.50, foodType: FoodType.Beverages),
        Food(name: "Cold Water", price: 1.00, foodType: FoodType.Beverages),
        Food(name: "All Cold Juice", price: 2.50, foodType: FoodType.Beverages),
        Food(name: "Soda Bottle", price: 2.50, foodType: FoodType.Beverages),
        
        // Lunch
        Food(name: "Hot Dog", price: 2.00, foodType: FoodType.Lunch),
        Food(name: "Hot or Mild Sausage Links", price: 5.00, foodType: FoodType.Lunch),
        Food(name: "Italian Hot or Mild Sausage Links", price: 6.00, foodType: FoodType.Lunch),
        Food(name: "Kielbasa", price: 6.00, foodType: FoodType.Lunch),
        Food(name: "Plain Chicken or Beef Steak", price: 8.00, foodType: FoodType.Lunch),
        Food(name: "Beef Cheese Steak", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Chicken Cheese Steak", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Grilled Chicken Breast with Cheese", price: 7.00, foodType: FoodType.Lunch),
        Food(name: "Grilled Chicken Wrap", price: 7.50, foodType: FoodType.Lunch),
        Food(name: "Avocado Chicken Wrap", price: 8.00, foodType: FoodType.Lunch),
        Food(name: "Meat Ball", price: 6.00, foodType: FoodType.Lunch),
        Food(name: "Ham Burger", price: 5.50, foodType: FoodType.Lunch),
        Food(name: "Beef Cheese Burger", price: 6.00, foodType: FoodType.Lunch),
        Food(name: "Salmon Cheese Burger", price: 6.50, foodType: FoodType.Lunch),
        Food(name: "Double Beef Cheese Burger", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Grilled Cheese", price: 4.00, foodType: FoodType.Lunch),
        
        // Cold Sandwiches
        Food(name: "Ham & Cheese", price: 6.00, foodType: FoodType.ColdSandwiches),
        Food(name: "Tuna Salad", price: 6.00, foodType: FoodType.ColdSandwiches),
        
        // Extras
        Food(name: "Add Egg", price: 0.50, foodType: FoodType.Others),
        Food(name: "Add Egg White", price: 0.50, foodType: FoodType.Others),
        Food(name: "Add Avocado", price: 0.50, foodType: FoodType.Others),
        Food(name: "Add Mushroom", price: 1.00, foodType: FoodType.Others),
        Food(name: "Extra Cheese", price: 0.50, foodType: FoodType.Others),
        Food(name: "Add Lettuce, Tomato", price: 0.50, foodType: FoodType.Others)
    ]
    
    static let NYGyro: [Food] = [
        // Platters
        Food(name: "Chicken Over Rice", price: 8.00, foodType: FoodType.Platter),
        Food(name: "Lamb Over Rice", price: 9.00, foodType: FoodType.Platter),
        Food(name: "Combo Over Rice", price: 9.00, foodType: FoodType.Platter),
        Food(name: "Fish Over Rice", price: 8.00, foodType: FoodType.Platter),
        Food(name: "Falafel Over Rice", price: 7.00, foodType: FoodType.Platter),
        Food(name: "Chicken Kabab Over Rice", price: 9.00, foodType: FoodType.Platter),
        Food(name: "Shrimp Over Rice", price: 10.00, foodType: FoodType.Platter),
        Food(name: "Shrimp Combo", price: 11.00, foodType: FoodType.Platter),
        
        // Sandwiches
        Food(name: "Chicken Gyro", price: 6.00, foodType: FoodType.Sandwiches),
        Food(name: "Lamb Gyro", price: 7.00, foodType: FoodType.Sandwiches),
        Food(name: "Fish Gyro", price: 6.00, foodType: FoodType.Sandwiches),
        Food(name: "Falafel Gyro", price: 5.00, foodType: FoodType.Sandwiches),
        Food(name: "Chicken Over Rice Sandwich", price: 7.00, foodType: FoodType.Sandwiches)
    ]
    
    static let eaglesExpress: [Food] = [
        // Baskets
        Food(name: "Shrimp Basket w/Fries or Rice", price: 8.00, foodType: FoodType.Baskets),
        Food(name: "Fish Finger w/Fries or Rice", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Finger w/Fries or Rice", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Hot Wings w/Fries or Rice", price: 10.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Wings w/Fries or Rice", price: 8.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Nuggets w/Fries or Rice", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Whiting Fish w/Fries or Rice", price: 9.00, foodType: FoodType.Baskets),
        Food(name: "Tilapia Fish w/Fries or Rice", price: 8.00, foodType: FoodType.Baskets),
        Food(name: "Philly Cheese Steak w/Fries", price: 9.00, foodType: FoodType.Baskets),
        Food(name: "Lamb Cheese Steak w/Fries", price: 9.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Cheese Steak w/Fries", price: 8.00, foodType: FoodType.Baskets),
        Food(name: "Cheeseburger w/Fries", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Burger w/Fries", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Fish Burger w/Fries", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Potato Wedges", price: 4.00, foodType: FoodType.Baskets),
        Food(name: "Veggie Samosa w/Fries", price: 5.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Samosa w/Fries", price: 5.00, foodType: FoodType.Baskets),
        Food(name: "Beef Patty Coco Bread", price: 3.00, foodType: FoodType.Baskets),
        Food(name: "Potato Wedges", price: 4.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Swiss Fries", price: 5.00, foodType: FoodType.Baskets)
    ]
    
    static let streetTacos: [Food] = [
        // Specialty Burritos
        Food(name: "Go-Go Burrito", price: 8.00, foodType: FoodType.SpecialtyBurritos),
        Food(name: "Carnitas & Plantain Burrito", price: 10.00, foodType: FoodType.SpecialtyBurritos),
        Food(name: "Rice & Bean Burrito", price: 7.00, foodType: FoodType.SpecialtyBurritos),
        Food(name: "Shrimp Burrito", price: 11.00, foodType: FoodType.SpecialtyBurritos),
        
        // Tacos
        Food(name: "Shrimp Tacos (2)", price: 11.00, foodType: FoodType.Tacos),
        
        // Quesadillas
        Food(name: "Shrimp Quesadilla", price: 11.00, foodType: FoodType.Quesadillas),
        Food(name: "Chicken Quesadilla", price: 10.00, foodType: FoodType.Quesadillas),
        Food(name: "Chorizo Quesadilla", price: 10.00, foodType: FoodType.Quesadillas),
        Food(name: "Al-Pastor Quesadilla", price: 10.00, foodType: FoodType.Quesadillas),
        Food(name: "Seitan Quesadilla", price: 10.00, foodType: FoodType.Quesadillas),
        Food(name: "Carnitas Quesadilla", price: 10.00, foodType: FoodType.Quesadillas),
        Food(name: "Carne Asada Quesadilla", price: 10.00, foodType: FoodType.Quesadillas),
        Food(name: "Ground Beef Quesadilla", price: 10.00, foodType: FoodType.Quesadillas),
        
        // Regular Burritos
        Food(name: "Chicken Burrito", price: 8.00, foodType: FoodType.RegularBurritos),
        Food(name: "Seitan Burrito", price: 9.00, foodType: FoodType.RegularBurritos),
        Food(name: "Carne Asada Burrito", price: 9.00, foodType: FoodType.RegularBurritos),
        Food(name: "Carnitas Burrito", price: 8.00, foodType: FoodType.RegularBurritos),
        Food(name: "Mixed Veggies Burrito", price: 7.00, foodType: FoodType.RegularBurritos),
        Food(name: "Spinach Burrito", price: 7.00, foodType: FoodType.RegularBurritos),
        Food(name: "Ground Beef Burrito", price: 8.00, foodType: FoodType.RegularBurritos),
        Food(name: "Chorizo Burrito", price: 8.00, foodType: FoodType.RegularBurritos),
        Food(name: "Al-Pastor Burrito", price: 9.00, foodType: FoodType.RegularBurritos),
        Food(name: "Sweet Potato Burrito", price: 7.00, foodType: FoodType.RegularBurritos),
        Food(name: "Plantain Burrito", price: 8.00, foodType: FoodType.RegularBurritos),
        
        // Enchiladas
        Food(name: "Chicken Enchiladas", price: 11.00, foodType: FoodType.Enchiladas),
        Food(name: "Seitan Enchiladas", price: 11.00, foodType: FoodType.Enchiladas),
        Food(name: "Chorizo Enchiladas", price: 11.00, foodType: FoodType.Enchiladas),
        Food(name: "Carnitas Enchiladas", price: 11.00, foodType: FoodType.Enchiladas),
        Food(name: "Al-Pastor Enchiladas", price: 11.00, foodType: FoodType.Enchiladas),
        Food(name: "Carne Asada Enchiladas", price: 11.00, foodType: FoodType.Enchiladas),
        Food(name: "Ground Beef Enchiladas", price: 11.00, foodType: FoodType.Enchiladas),
        Food(name: "Mixed Veggies Enchiladas", price: 11.00, foodType: FoodType.Enchiladas),
        
        // Egg Burritos
        Food(name: "Steak & Egg Burrito", price: 12.00, foodType: FoodType.EggBurritos),
        Food(name: "Chorizo & Egg Burrito", price: 12.00, foodType: FoodType.EggBurritos),
        Food(name: "Plantain & Egg Burrito", price: 12.00, foodType: FoodType.EggBurritos),
        
        // Extras
        Food(name: "Add Guacamole", price: 2.00, foodType: FoodType.Others)
    ]
    
    static let NyHalalGyro: [Food] = [
        // Rice section
        Food(name: "Chicken Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Lamb over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Falafel over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Combo over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Fish over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Kabab over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        Food(name: "Chicken Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        Food(name: "Lamb Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        Food(name: "Fish Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        Food(name: "Falafel Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        
        // Gyro section
        Food(name: "Chicken Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Lamb Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Combo Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Falafel Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Fish Gyro", price: 7.00, foodType: FoodType.Gyro),
        
        // Salad section
        Food(name: "Chicken Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Lamb Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Combo Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Fish Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Shrimp Salad", price: 9.00, foodType: FoodType.Salad),
        
        // Drinks
        Food(name: "Soda", price: 2.00, foodType: FoodType.Drink),
        Food(name: "Water", price: 2.00, foodType: FoodType.Drink),
        
        // Others
        Food(name: "Extra $1 charge with all electronic payments", foodType: FoodType.Others)
        
    ]
}

extension Food {
    static let mexiCali: [Food] = [
        // Classic Burritos
        Food(name: "Pork", price: 7.00, foodType: FoodType.ClassicBurritos),
        Food(name: "Chicken", price: 7.00, foodType: FoodType.ClassicBurritos),
        Food(name: "Beef", price: 7.00, foodType: FoodType.ClassicBurritos),
        Food(name: "Pollo Y Papas", price: 7.00, foodType: FoodType.ClassicBurritos),
        Food(name: "Chicken Primavera", price: 8.00, foodType: FoodType.ClassicBurritos),
        Food(name: "El Philadelphia", price: 8.00, foodType: FoodType.ClassicBurritos),
        Food(name: "Chicken Fajita", price: 8.00, foodType: FoodType.ClassicBurritos),
        Food(name: "Beef Fajita", price: 8.00, foodType: FoodType.ClassicBurritos),
        Food(name: "Pork Fajita", price: 8.00, foodType: FoodType.ClassicBurritos),
        Food(name: "The Mexican", price: 8.00, foodType: FoodType.ClassicBurritos),
        
        // Vegetarian Burritos
        Food(name: "Vegetarian Bean", price: 6.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Spinach", price: 7.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Sweet Potato", price: 7.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Roasted Peppers", price: 7.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Sweet Potato & Roasted Peppers", price: 8.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Spinach & Roasted Peppers", price: 8.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Tofu Fajita", price: 8.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Tofu", price: 7.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Tofu Y Papas", price: 8.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "The Cali", price: 8.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Guacamole", price: 7.00, foodType: FoodType.VegetarianBurritos),
        
        // Quesadillas
        Food(name: "Quesadilla (Chicken, Beef, Pork or Tofu)", price: 8.00, foodType: FoodType.Quesadillas),
        
        // Burrito Bowls
        Food(name: "Burrito Bowl (Any burrito as a bowl)", price: 8.00, foodType: FoodType.BurritoBowls),
        
        // Specialty Items
        Food(name: "Chicken San Diego Burrito", price: 8.00, foodType: FoodType.SpecialtyItems),
        
        // Enchiladas
        Food(name: "Cheese Enchiladas", price: 8.00, foodType: FoodType.Enchiladas),
        Food(name: "Chicken, Beef, Tofu, or Pork Enchiladas", price: 9.00, foodType: FoodType.Enchiladas),
        
        // Taco Platter
        Food(name: "Grilled Flat Tacos (3) - Beef, Chicken, Pork, Tofu, or Sweet Potato", price: 8.00, foodType: FoodType.TacoPlatter),
        Food(name: "Grilled Flat Tacos (4) - Beef, Chicken, Pork, Tofu, or Sweet Potato", price: 10.00, foodType: FoodType.TacoPlatter)
    ]
}

extension Food {
    static let crispyMexican: [Food] = [
        // Regular Burritos
        Food(name: "Grilled Chicken Burrito", price: 10.00, foodType: FoodType.RegularBurritos),
        Food(name: "Ground Beef Burrito", price: 10.00, foodType: FoodType.RegularBurritos),
        Food(name: "Chicken Tinga Burrito", price: 10.00, foodType: FoodType.RegularBurritos),
        Food(name: "Steak Burrito", price: 10.00, foodType: FoodType.RegularBurritos),
        Food(name: "Beef Barbacoa Burrito", price: 10.00, foodType: FoodType.RegularBurritos),
        Food(name: "Pastor (Pork) Burrito", price: 10.00, foodType: FoodType.RegularBurritos),
        Food(name: "Carnitas (Pork) Burrito", price: 10.00, foodType: FoodType.RegularBurritos),
        
        // Vegetarian Burritos
        Food(name: "Portobella Mushroom Burrito", price: 10.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Veggie Burrito", price: 10.00, foodType: FoodType.VegetarianBurritos),
        Food(name: "Plain Burrito", price: 8.00, foodType: FoodType.VegetarianBurritos),
        
        // Crispy Tacos
        Food(name: "Portobella Mushroom Crispy Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Grilled Chicken Crispy Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Ground Beef Crispy Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Beef Barbacoa Crispy Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Pastor (Pork) Crispy Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Carnitas (Pork) Crispy Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Veggie Crispy Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Steak Crispy Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "3 Crispy Tacos", price: 9.00, foodType: FoodType.Tacos),
        
        // Soft Tacos
        Food(name: "Portobella Mushroom Soft Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Grilled Chicken Soft Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Ground Beef Soft Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Beef Barbacoa Soft Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Pastor (Pork) Soft Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Carnitas (Pork) Soft Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Veggie Soft Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "Steak Soft Taco", price: 3.00, foodType: FoodType.Tacos),
        Food(name: "3 Soft Tacos", price: 9.00, foodType: FoodType.Tacos),
        
        // Quesadillas
        Food(name: "Portobella Mushroom Quesadilla", price: 9.00, foodType: FoodType.Quesadillas),
        Food(name: "Grilled Chicken Quesadilla", price: 9.00, foodType: FoodType.Quesadillas),
        Food(name: "Beans and Cheese Quesadilla", price: 6.00, foodType: FoodType.Quesadillas),
        Food(name: "Chicken Tinga Quesadilla", price: 9.00, foodType: FoodType.Quesadillas),
        Food(name: "Plain Cheese Quesadilla", price: 6.00, foodType: FoodType.Quesadillas),
        Food(name: "Steak Quesadilla", price: 9.00, foodType: FoodType.Quesadillas),
        Food(name: "Ground Beef Quesadilla", price: 9.00, foodType: FoodType.Quesadillas),
        Food(name: "Beef Barbacoa Quesadilla", price: 9.00, foodType: FoodType.Quesadillas),
        Food(name: "Pastor (Pork) Quesadilla", price: 9.00, foodType: FoodType.Quesadillas),
        Food(name: "Carnitas (Pork) Quesadilla", price: 9.00, foodType: FoodType.Quesadillas),
        Food(name: "Veggie Quesadilla", price: 9.00, foodType: FoodType.Quesadillas)
    ]
}

extension Food {
    static let liamKitchen: [Food] = [
        // Rice Bowl
        Food(name: "Chicken Shiitake Mushroom Rice Bowl", price: 10.00, foodType: FoodType.RiceBowl),
        Food(name: "Crispy Chicken Rice Bowl", price: 11.00, foodType: FoodType.RiceBowl),
        Food(name: "Taiwanese Braised Pork Rice Bowl", price: 10.00, foodType: FoodType.RiceBowl),
        
        // Soup & Appetizer
        Food(name: "Wonton Soup (12 pcs)", price: 10.00, foodType: FoodType.SoupAppetizer),
        Food(name: "Wonton Noodle Soup (8 pcs)", price: 11.00, foodType: FoodType.SoupAppetizer),
        Food(name: "Vegetable Spring Rolls", price: 3.50, foodType: FoodType.SoupAppetizer),
        
        // Daily Special
        Food(name: "Check their WeChat group", foodType: FoodType.DailySpecial),
        
        // Fried Rice
        Food(name: "Chicken Fried Rice", price: 9.00, foodType: FoodType.FriedRice),
        Food(name: "Shrimp Fried Rice", price: 10.00, foodType: FoodType.FriedRice),
        
        // Drinks
        Food(name: "HK Style Boba Milk Tea", price: 6.00, foodType: FoodType.Drinks),
        Food(name: "Iced HK Style Milk Tea", price: 5.75, foodType: FoodType.Drinks),
        Food(name: "Chilled HK Milk Tea", price: 6.25, foodType: FoodType.Drinks),
        Food(name: "Hot HK Style Milk Tea", price: 6.00, foodType: FoodType.Drinks),
        Food(name: "Lemon Iced Tea", price: 4.25, foodType: FoodType.Drinks),
        Food(name: "Passion Fruit Lemon Iced Tea", price: 5.25, foodType: FoodType.Drinks)
    ]
}

extension Food {
    static let donMemoTacos: [Food] = [
        // Regular Burrito
        Food(name: "Burrito", price: 12.00, foodType: FoodType.RegularBurrito),
        
        // Breakfast Burrito
        Food(name: "Breakfast Burrito", price: 12.00, foodType: FoodType.BreakfastBurrito),
        
        // Quesadilla
        Food(name: "Quesadilla", price: 12.00, foodType: FoodType.Quesadillas),
        
        // Torta
        Food(name: "Torta", price: 12.00, foodType: FoodType.Torta),
        
        // Regular Taco
        Food(name: "Taco", price: 4.00, foodType: FoodType.RegularTaco),
        
        // Specialty Tacos
        Food(name: "Birria Taco (3)", price: 17.00, foodType: FoodType.SpecialtyTaco),
        Food(name: "Fish Taco", price: 5.00, foodType: FoodType.SpecialtyTaco),
        
        // Breakfast Taco
        Food(name: "Breakfast Taco", price: 5.00, foodType: FoodType.BreakfastTaco),
        
        // Sides
        Food(name: "Guacamole & Chips", price: 10.00, foodType: FoodType.Sides),
        Food(name: "Add Cheese", price: 1.00, foodType: FoodType.Sides),
        
        // Protein Choices ($2 extra)
        Food(name: "Asada", price: 2.00, foodType: FoodType.ProteinChoices),
        Food(name: "Pollo", price: 2.00, foodType: FoodType.ProteinChoices),
        Food(name: "Al Pastor", price: 2.00, foodType: FoodType.ProteinChoices),
        Food(name: "Carnitas", price: 2.00, foodType: FoodType.ProteinChoices)
    ]
}

extension Food {
    static let UPennGyro: [Food] = [
        // Rice Platters
        Food(name: "Chicken Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Lamb Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Fish Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Falafel Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Shrimp Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Any 2 Mix Over Rice", price: 7.00, foodType: FoodType.Rice),
        
        // Gyros
        Food(name: "Chicken Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Lamb Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Falafel Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Fish Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Any 2 Mix Gyro", price: 7.00, foodType: FoodType.Gyro)
    ]
}

extension Food {
    static let CaribbeanFeast: [Food] = [
        // Main Dishes
        Food(name: "Jerk Chicken", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Jerk/BBQ Chicken", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Stew Beef", price: 11.00, foodType: FoodType.Lunch),
        Food(name: "Oxtails", price: 12.00, foodType: FoodType.Lunch),
        Food(name: "Curry Chicken", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Vegetarian Chicken (Soy Meat Product)", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Vegetarian Beef (Soy Meat Product)", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Curry Goat", price: 11.00, foodType: FoodType.Lunch),
        Food(name: "Fried Fish", price: 11.00, foodType: FoodType.Lunch),
        Food(name: "Jerk/Grill Salmon", price: 12.00, foodType: FoodType.Lunch),
        Food(name: "Mac & Cheese", price: 5.00, foodType: FoodType.Lunch),
        
        // Sides
        Food(name: "Ripe Plantains", price: 3.00, foodType: FoodType.Sides),
        Food(name: "Collard Greens", price: 3.00, foodType: FoodType.Sides),
        Food(name: "Garlic Spinach", price: 3.00, foodType: FoodType.Sides),
        Food(name: "Rice & Beans", price: 3.00, foodType: FoodType.Sides),
        Food(name: "Steamed Cabbage", price: 3.00, foodType: FoodType.Sides),
        Food(name: "Jamaican Patties", price: 4.00, foodType: FoodType.Sides),
        
        // Special Note
        Food(name: "Halal Meat Available", foodType: FoodType.Others)
    ]
}

extension Food {
    static let KoreanPicnic: [Food] = [
        // Main dishes
        Food(name: "Beef Bulgogi Bowl", price: 14.00, foodType: FoodType.Lunch),
        Food(name: "Spicy Pork or Chicken Bulgogi Bowl", price: 12.00, foodType: FoodType.Lunch),
        Food(name: "Bulgogi Bibimbap", price: 13.00, foodType: FoodType.Lunch),
        Food(name: "Jap Chae Bap", price: 12.00, foodType: FoodType.Lunch),
        Food(name: "KFC Korean Fried Chicken", price: 13.00, foodType: FoodType.Lunch),
        Food(name: "Kimchi Bokk Eumbap", price: 13.00, foodType: FoodType.Lunch),
        Food(name: "Kim Bap", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Korean Ramen Soup", price: 8.00, foodType: FoodType.Lunch),
        
        // Sides
        Food(name: "Mandu 5pcs", price: 5.00, foodType: FoodType.Sides),
        Food(name: "White Rice", price: 2.00, foodType: FoodType.Sides),
        Food(name: "Cheese Dog", price: 5.00, foodType: FoodType.Sides),
        
        // Extras
        Food(name: "Extra Order 3pcs Dumpling", price: 3.00, foodType: FoodType.Others),
        Food(name: "Add Any Meat", price: 3.00, foodType: FoodType.Others)
    ]
}

extension Food {
    static let PennHalal: [Food] = [
        // Rice Special
        Food(name: "Chicken Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Lamb Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Fish Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Flafel Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Combo Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Kabab Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Mix Veggie Over Rice", price: 7.00, foodType: FoodType.Rice),
        Food(name: "Shrimp Over Rice", price: 9.00, foodType: FoodType.Rice),
        
        // Gyros
        Food(name: "Chicken Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Lamb Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Shrimp Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Combo Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Chicken Quesadillas", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Flafel Sandwich", price: 7.00, foodType: FoodType.Sandwiches),
        Food(name: "Kabab Sandwich", price: 7.00, foodType: FoodType.Sandwiches),
        
        // Burgers
        Food(name: "Chicken Cheesesteak", price: 7.00, foodType: FoodType.Sandwiches),
        Food(name: "Philly Cheesesteak", price: 7.00, foodType: FoodType.Sandwiches),
        Food(name: "BBQ Chicken Cheesesteak", price: 7.00, foodType: FoodType.Sandwiches),
        Food(name: "Cheese Burger", price: 7.00, foodType: FoodType.Sandwiches),
        Food(name: "Dubble Cheese Burger", price: 8.00, foodType: FoodType.Sandwiches),
        
        // Salad Special
        Food(name: "Chicken Over Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Lamb Over Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Fish Over Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Flafel Over Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Kabab Over Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Combo Over Salad", price: 9.00, foodType: FoodType.Salad),
        
        // Hoagies
        Food(name: "Chicken Hoagie", price: 9.00, foodType: FoodType.Sandwiches),
        Food(name: "Lamb Hoagie", price: 9.00, foodType: FoodType.Sandwiches),
        Food(name: "Fish Hoagie", price: 9.00, foodType: FoodType.Sandwiches),
        Food(name: "Falafel Hoagie", price: 9.00, foodType: FoodType.Sandwiches),
        Food(name: "Kabab Hoagie", price: 9.00, foodType: FoodType.Sandwiches),
        Food(name: "Combo Hoagie", price: 9.00, foodType: FoodType.Sandwiches),
        Food(name: "Shrimp Hoagie", price: 9.00, foodType: FoodType.Sandwiches),
        
        // Others
        Food(name: "French Fries", price: 3.50, foodType: FoodType.Others),
        Food(name: "Cheese Fries", price: 4.50, foodType: FoodType.Others),
        Food(name: "Fries", price: 3.50, foodType: FoodType.Others),
        Food(name: "Soda", price: 2.00, foodType: FoodType.Drink)
    ]
}

extension Food {
    static let GeorgesLunchTruck: [Food] = [
        // Breakfast
        Food(name: "Egg White & Cheese", price: 3.75, foodType: FoodType.Breakfast),
        Food(name: "Egg & Cheese", price: 3.25, foodType: FoodType.Breakfast),
        Food(name: "Bacon, Egg & Cheese", price: 4.25, foodType: FoodType.Breakfast),
        Food(name: "With Hashbrown", price: 4.50, foodType: FoodType.Breakfast),
        Food(name: "With Porkroll/Turkey Ham/Scrapple", price: 4.50, foodType: FoodType.Breakfast),
        Food(name: "With Beef Hot Sausage", price: 4.75, foodType: FoodType.Breakfast),
        Food(name: "Bagel w/Cream Cheese", price: 2.75, foodType: FoodType.Breakfast),
        Food(name: "Muffin Toasted w/Butter", price: 2.25, foodType: FoodType.Breakfast),
        
        // Sandwiches & Hoagies
        Food(name: "Bacon, Lettuce and Tomato", price: 5.00, foodType: FoodType.Sandwiches),
        Food(name: "Tuna (Lettuce, Cheese and Tomato)", price: 5.00, foodType: FoodType.Sandwiches),
        Food(name: "Egg Salad", price: 5.00, foodType: FoodType.Sandwiches),
        Food(name: "Egg Salad BLT", price: 5.50, foodType: FoodType.Sandwiches),
        Food(name: "Cheese", price: 4.50, foodType: FoodType.Sandwiches),
        Food(name: "Ham & Cheese", price: 5.00, foodType: FoodType.Sandwiches),
        Food(name: "Italian Hoagie", price: 6.00, foodType: FoodType.Sandwiches),
        Food(name: "Turkey and Bacon Double Decker", price: 5.75, foodType: FoodType.Sandwiches),
        Food(name: "Crispy Turkey Bacon Lettuce and Tomato", price: 4.75, foodType: FoodType.Sandwiches),
        
        // Grilled Sandwiches
        Food(name: "Grilled Cheese", price: 3.25, foodType: FoodType.GrilledSandwiches),
        Food(name: "w/Tomatoes", price: 3.75, foodType: FoodType.GrilledSandwiches),
        Food(name: "w/(Choose One) Bacon, Ham, Turkey", price: 5.00, foodType: FoodType.GrilledSandwiches),
        
        // Quarter Pound Burgers
        Food(name: "Hamburger", price: 4.25, foodType: FoodType.Burgers),
        Food(name: "Cheeseburger", price: 5.00, foodType: FoodType.Burgers),
        Food(name: "w/Bacon or Sunny Egg", price: 5.50, foodType: FoodType.Burgers),
        Food(name: "Double Cheeseburger", price: 6.75, foodType: FoodType.Burgers),
        
        // Steaks
        Food(name: "Chicken Cheese Steak", price: 6.75, foodType: FoodType.Steaks),
        Food(name: "Cheese Steak", price: 6.75, foodType: FoodType.Steaks),
        Food(name: "w/Mushrooms", price: 7.25, foodType: FoodType.Steaks),
        Food(name: "or Lettuce and Tomatoes", price: 7.25, foodType: FoodType.Steaks),
        Food(name: "Steak Egg and Cheese", price: 8.00, foodType: FoodType.Steaks),
        
        // Sides
        Food(name: "French Fries", price: 2.50, foodType: FoodType.Sides),
        Food(name: "Cheese Fries", price: 3.00, foodType: FoodType.Sides),
        Food(name: "Beef Hot Dog", price: 2.00, foodType: FoodType.Sides),
        Food(name: "Beef Hot Sausage", price: 4.00, foodType: FoodType.Sides),
        Food(name: "Chips", price: 0.75, foodType: FoodType.Sides),
        Food(name: "Hash Brown", price: 1.00, foodType: FoodType.Sides),
        
        // Special Combo
        Food(name: "Cheeseburger + FF + Can Soda or Water", price: 7.75, foodType: FoodType.SpecialCombo),
        Food(name: "Cheesesteak + FF + Can Soda or Water", price: 9.25, foodType: FoodType.SpecialCombo),
        Food(name: "2 Hot Dogs + FF + Can Soda or Water", price: 7.00, foodType: FoodType.SpecialCombo),
        Food(name: "Egg and Cheese (Pork Roll, Sausage, Ham or Bacon)+Hash Brown+Coffee", price: 5.75, foodType: FoodType.SpecialCombo),
        
        // Drinks
        Food(name: "Hot Coffee, Tea or Chocolate (Small)", price: 1.25, foodType: FoodType.Drink),
        Food(name: "Hot Coffee, Tea or Chocolate (Large)", price: 1.75, foodType: FoodType.Drink),
        Food(name: "Can Soda or Water", price: 1.00, foodType: FoodType.Drink)
    ]
}

extension Food {
    static let BreakfastLunch: [Food] = [
        // Lunch Platters (Choice of White Rice or Salad)
        Food(name: "Teriyaki Chicken", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Teriyaki Shrimp", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Teriyaki Chicken + Shrimp", price: 12.00, foodType: FoodType.Lunch),
        Food(name: "Grilled Chicken / General Tso's Spicy", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Beef Rendang", price: 11.00, foodType: FoodType.Lunch),
        Food(name: "Thai Sweet & Spicy", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Bourbon Chicken", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Bourbon Steak", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Bulgogi Chicken", price: 9.00, foodType: FoodType.Lunch),
        Food(name: "Bulgogi Steak", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Curry Chicken", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Broccoli Chicken", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Broccoli Shrimp", price: 11.00, foodType: FoodType.Lunch),
        Food(name: "Broccoli Chicken + Shrimp", price: 12.00, foodType: FoodType.Lunch),
        Food(name: "Tofu + Chicken with Honey BBQ Sauce", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Spicy Shrimp Tempura", price: 10.00, foodType: FoodType.Lunch),
        
        // Vegetable Platters
        Food(name: "Veggie Tofu Teriyaki", price: 9.00, foodType: FoodType.Vegetarian),
        Food(name: "Sweet & Spicy Tofu", price: 9.00, foodType: FoodType.Vegetarian),
        Food(name: "Tofu Broccoli", price: 9.00, foodType: FoodType.Vegetarian),
        Food(name: "Veggie Tofu with Honey BBQ", price: 9.00, foodType: FoodType.Vegetarian),
        
        // Rice & Noodles
        Food(name: "Fried Rice - Chicken", price: 9.00, foodType: FoodType.FriedRice),
        Food(name: "Fried Rice - Shrimp", price: 10.00, foodType: FoodType.FriedRice),
        Food(name: "Fried Rice - Beef", price: 10.00, foodType: FoodType.FriedRice),
        Food(name: "Fried Rice - Chicken + Shrimp", price: 11.00, foodType: FoodType.FriedRice),
        Food(name: "Lo Mein - Chicken", price: 9.00, foodType: FoodType.Noodles),
        Food(name: "Lo Mein - Shrimp", price: 10.00, foodType: FoodType.Noodles),
        Food(name: "Lo Mein - Beef", price: 10.00, foodType: FoodType.Noodles),
        Food(name: "Lo Mein - Chicken + Shrimp", price: 11.00, foodType: FoodType.Noodles)
    ]
}
extension Food {
    static let KingsHalalFry: [Food] = [
        // Rice Special
        Food(name: "Chicken Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Lamb over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Falafel over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Combo over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Fish over Rice", price: 8.00, foodType: FoodType.Rice),
        Food(name: "Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        Food(name: "Chicken Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        Food(name: "Lamb Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        Food(name: "Fish Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        Food(name: "Falafel Shrimp over Rice", price: 9.00, foodType: FoodType.Rice),
        Food(name: "Kabab Over Rice", price: 8.00, foodType: FoodType.Rice),
        
        // Gyro Special
        Food(name: "Chicken Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Lamb Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Combo Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Falafel Gyro", price: 7.00, foodType: FoodType.Gyro),
        Food(name: "Fish Gyro", price: 7.00, foodType: FoodType.Gyro),
        
        // Salad Special
        Food(name: "Chicken Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Lamb Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Combo Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Fish Salad", price: 8.00, foodType: FoodType.Salad),
        Food(name: "Shrimp Salad", price: 9.00, foodType: FoodType.Salad),
        
        // Baskets (from image 2)
        Food(name: "Shrimp Basket w/Fries or Rice", price: 8.00, foodType: FoodType.Baskets),
        Food(name: "Fish Finger w/Fries or Rice", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Finger w/Fries or Rice", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Hot Wings w/Fries or Rice", price: 10.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Wings w/Fries or Rice", price: 8.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Nuggets w/Fries or Rice", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Whiting Fish w/Fries or Rice", price: 9.00, foodType: FoodType.Baskets),
        Food(name: "Tilapia Fish w/Fries or Rice", price: 8.00, foodType: FoodType.Baskets),
        Food(name: "Philly Cheese Steak w/Fries", price: 9.00, foodType: FoodType.Baskets),
        Food(name: "Lamb Cheese Steak w/Fries", price: 9.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Cheese Steak w/Fries", price: 8.00, foodType: FoodType.Baskets),
        Food(name: "Cheeseburger w/Fries", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Chicken Burger w/Fries", price: 7.00, foodType: FoodType.Baskets),
        Food(name: "Fish Burger w/Fries", price: 7.00, foodType: FoodType.Baskets),
        
        // Sides
        Food(name: "Chicken Samosa w/Fries", price: 5.00, foodType: FoodType.Sides),
        Food(name: "Veggie Samosa w/Fries", price: 5.00, foodType: FoodType.Sides),
        Food(name: "Beef Patty Coco Bread", price: 3.00, foodType: FoodType.Sides),
        Food(name: "Potato Wedges", price: 4.00, foodType: FoodType.Sides),
        Food(name: "Chicken Swiss Fries", price: 5.00, foodType: FoodType.Sides),
        
        // Other Info
        Food(name: "Extra $1 charge with all electronic payments", foodType: FoodType.Others)
    ]
}

extension Food {
    static let KimsFoodTruck: [Food] = [
        // Appetizers
        Food(name: "Vegetable Roll", price: 1.50, foodType: FoodType.Appetizers),
        Food(name: "Shrimp Roll", price: 1.50, foodType: FoodType.Appetizers),
        Food(name: "Tea Egg", price: 1.00, foodType: FoodType.Appetizers),
        Food(name: "Fried Chicken Drumstick", price: 2.00, foodType: FoodType.Appetizers),
        
        // Soup
        Food(name: "Ribs Soup", price: 3.00, foodType: FoodType.Soup),
        Food(name: "Hot & Sour Soup", price: 3.00, foodType: FoodType.Soup),
        
        // Fried Rice, Lo Mein, Mei Fun, Chow Fun or Singapore Noodles
        Food(name: "Vegetable Fried Rice/Noodles", price: 9.00, foodType: FoodType.FriedRice),
        Food(name: "Chicken or Pork Fried Rice/Noodles", price: 10.00, foodType: FoodType.FriedRice),
        Food(name: "Shrimp or Beef Fried Rice/Noodles", price: 10.00, foodType: FoodType.FriedRice),
        Food(name: "Subgum Fried Rice/Noodles", price: 11.00, foodType: FoodType.FriedRice),
        Food(name: "Pork Lo Mein", price: 10.00, foodType: FoodType.Noodles),
        Food(name: "Beef Chow Fun", price: 10.00, foodType: FoodType.Noodles),
        Food(name: "Chicken Singapore Mei Fun", price: 10.00, foodType: FoodType.Noodles),
        
        // Our Special
        Food(name: "Oriental Beef", price: 12.00, foodType: FoodType.Special),
        Food(name: "Happy Family", price: 13.00, foodType: FoodType.Special),
        Food(name: "Four Season", price: 12.00, foodType: FoodType.Special),
        Food(name: "Seafood Triple", price: 13.00, foodType: FoodType.Special),
        Food(name: "Black Bean Ribs", price: 10.00, foodType: FoodType.Special),
        Food(name: "Ginger Chicken", price: 10.00, foodType: FoodType.Special),
        Food(name: "Salt Pepper Spare Rib", price: 10.00, foodType: FoodType.Special),
        Food(name: "Braised Pork", price: 10.00, foodType: FoodType.Special),
        Food(name: "Sweet Sour Ribs", price: 10.00, foodType: FoodType.Special),
        Food(name: "General Tso's Chicken", price: 10.00, foodType: FoodType.Special),
        Food(name: "Sesame Chicken", price: 10.00, foodType: FoodType.Special),
        Food(name: "Orange Chicken", price: 10.00, foodType: FoodType.Special),
        Food(name: "B.B.Q Chicken", price: 10.00, foodType: FoodType.Special),
        Food(name: "B.B.Q Pork Chop", price: 10.00, foodType: FoodType.Special),
        Food(name: "Boneless Spareribs", price: 11.00, foodType: FoodType.Special),
        Food(name: "Salt Crispy Chicken", price: 10.00, foodType: FoodType.Special),
        Food(name: "Tomato Egg", price: 9.00, foodType: FoodType.Special),
        
        // Fish
        Food(name: "Crispy Fish", price: 11.00, foodType: FoodType.Fish),
        Food(name: "Black Pepper Fish", price: 11.00, foodType: FoodType.Fish),
        Food(name: "Sweet & Sour Fish", price: 11.00, foodType: FoodType.Fish),
        
        // Teriyaki or Mongolia
        Food(name: "Teriyaki Tofu", price: 10.00, foodType: FoodType.Teriyaki),
        Food(name: "Teriyaki Chicken", price: 11.00, foodType: FoodType.Teriyaki),
        Food(name: "Teriyaki Pork", price: 11.00, foodType: FoodType.Teriyaki),
        Food(name: "Teriyaki Beef", price: 11.00, foodType: FoodType.Teriyaki),
        Food(name: "Teriyaki Shrimp", price: 11.00, foodType: FoodType.Teriyaki),
        Food(name: "Teriyaki Squid", price: 11.00, foodType: FoodType.Teriyaki),
        Food(name: "Teriyaki Seitan", price: 11.00, foodType: FoodType.Teriyaki),
        Food(name: "Mongolia Tofu", price: 10.00, foodType: FoodType.Mongolia),
        Food(name: "Mongolia Seitan", price: 11.00, foodType: FoodType.Mongolia),
        Food(name: "Mongolia Chicken", price: 11.00, foodType: FoodType.Mongolia),
        Food(name: "Mongolia Pork", price: 11.00, foodType: FoodType.Mongolia),
        Food(name: "Mongolia Beef", price: 11.00, foodType: FoodType.Mongolia),
        Food(name: "Mongolia Shrimp", price: 11.00, foodType: FoodType.Mongolia),
        Food(name: "Mongolia Squid", price: 11.00, foodType: FoodType.Mongolia),
        
        // Chef's Special Tofu
        Food(name: "General Tso's Tofu", price: 10.00, foodType: FoodType.SpecialTofu),
        Food(name: "Sesame Tofu", price: 10.00, foodType: FoodType.SpecialTofu),
        Food(name: "Orange Tofu", price: 10.00, foodType: FoodType.SpecialTofu),
        Food(name: "Mapo Tofu", price: 9.00, foodType: FoodType.SpecialTofu),
        
        // Additional items visible in handwritten section
        Food(name: "Curry Chicken", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Pepper Steak", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Szechuan Chicken", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Hunan Chicken", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Chicken Breast", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Kung Pao Chicken", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Chicken Garlic Sauce", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Green Pepper Onion w/ Squid", price: 11.00, foodType: FoodType.Lunch),
        Food(name: "Green Pepper Onion w/ Sausage", price: 10.00, foodType: FoodType.Lunch),
        Food(name: "Sausage Fried Rice", price: 10.00, foodType: FoodType.FriedRice),
        
        // Drinks
        Food(name: "Soda: Coke, Diet Coke, Ginger Ale", price: 1.00, foodType: FoodType.Drink),
        Food(name: "Bottled Soda: Pepsi, Diet Pepsi", price: 1.50, foodType: FoodType.Drink),
        Food(name: "Red Bull, Coconut Drink, Snapple", price: 2.00, foodType: FoodType.Drink),
        Food(name: "Gatorade", price: 2.00, foodType: FoodType.Drink)
    ]
}
