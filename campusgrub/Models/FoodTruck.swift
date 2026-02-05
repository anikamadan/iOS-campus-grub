//
//  FoodTruck.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//
//  Right now the following is a bunch of make-up places.
//  Need update later
//

import Foundation
import CoreLocation

struct FoodTruck: Identifiable, Hashable, Codable {
    var id = UUID()
    var name: String
    var imageName: String
    var menuImageName: String
    var cuisineType: CuisineType
    var description: String
    
    private var latitude: Double
    private var longitude: Double
    
    var location: CLLocation {
        get {
            return CLLocation(latitude: latitude, longitude: longitude)
        }
    }
    
    init(name: String, imageName: String, menuImageName: String, cuisineType: CuisineType, description: String, location: CLLocation) {
        self.name = name
        self.imageName = imageName
        self.menuImageName = menuImageName
        self.cuisineType = cuisineType
        self.description = description
        self.latitude = location.coordinate.latitude
        self.longitude = location.coordinate.longitude
    }
    
    
    static let foodTrucks: [FoodTruck] = [
        // actual locations
        FoodTruck(
            name: "Halal Gyro Cart",
            imageName: "halalGyroCart",
            menuImageName: "halalGyroCartMenu",
            cuisineType: CuisineType.MiddleEastern,
            description: "A middle eastern food truck",
            location: CLLocation(latitude: CLLocationCoordinate2D.halalGyroCart.latitude, longitude: CLLocationCoordinate2D.halalGyroCart.longitude)),
            
        FoodTruck(
            name: "New York Famous Gyro",
            imageName: "NYFamousGyro",
            menuImageName: "NYFamousGyroMenu",
            cuisineType: CuisineType.MiddleEastern,
            description: "A middle eastern food truck",
            location: CLLocation(latitude: CLLocationCoordinate2D.NYFamousGyro.latitude, longitude: CLLocationCoordinate2D.NYFamousGyro.longitude)
        ),
    
        FoodTruck(
            name: "Smoothie Truck Near Weitzman",
            imageName: "SmoothieTruck",
            menuImageName: "SmoothieTruckMenu",
            cuisineType: CuisineType.American,
            description: "A smoothie truck near the school of design.",
            location: CLLocation(latitude: CLLocationCoordinate2D.SmoothieTruck.latitude, longitude: CLLocationCoordinate2D.SmoothieTruck.longitude)
        ),
        
        FoodTruck(
            name: "Halal Cart Near Weitzman",
            imageName: "WeitzmanHalalCart",
            menuImageName: "WeitzmanHalalCartMenu",
            cuisineType: CuisineType.MiddleEastern,
            description: "A middle eastern food truck.",
            location: CLLocation(latitude: CLLocationCoordinate2D.WeitzmanHalalCart.latitude, longitude: CLLocationCoordinate2D.WeitzmanHalalCart.longitude)
        ),
        
        FoodTruck(
            name: "Vietnamese Food Truck near DRL",
            imageName: "VietDRL",
            menuImageName: "VietDRLMenu",
            cuisineType: CuisineType.Vietnamese,
            description: "A vietnamese food truck.",
            location: CLLocation(latitude: CLLocationCoordinate2D.VietDRL.latitude, longitude: CLLocationCoordinate2D.VietDRL.longitude)
        ),
        
        FoodTruck(
            name: "Lyn's Breakfast & Lunch",
            imageName: "LynBreakfast",
            menuImageName: "LynBreakfastMenu",
            cuisineType: CuisineType.American,
            description: "An american food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.LynBreakfast.latitude, longitude: CLLocationCoordinate2D.LynBreakfast.longitude)
        ),
        
        FoodTruck(
            name: "Cheesesteak Food Truck Near Riepe",
            imageName: "RiepeCheesesteak",
            menuImageName: "RiepeCheesesteakMenu",
            cuisineType: CuisineType.American,
            description: "An american food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.RiepeCheesesteak.latitude, longitude: CLLocationCoordinate2D.RiepeCheesesteak.longitude)
        ),
        
        FoodTruck(
            name: "NY Gyro",
            imageName: "NYGyro",
            menuImageName: "NYGyroMenu",
            cuisineType: CuisineType.Mediterranean,
            description: "An Middleterranean food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.NYGyro.latitude, longitude: CLLocationCoordinate2D.NYGyro.longitude)
        ),
        
        FoodTruck(
            name: "Eagles Express",
            imageName: "EaglesExpress",
            menuImageName: "EaglesExpressMenu",
            cuisineType: CuisineType.American,
            description: "An american food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.EaglesExpress.latitude, longitude: CLLocationCoordinate2D.EaglesExpress.longitude)
        ),
        
        FoodTruck(
            name: "Street Tacos",
            imageName: "StreetTacos",
            menuImageName: "StreetTacosMenu",
            cuisineType: CuisineType.Mexican,
            description: "A mexican food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.StreetTacos.latitude, longitude: CLLocationCoordinate2D.StreetTacos.longitude)
        ),
        
        FoodTruck(
            name: "New York Halal Gyros",
            imageName: "NYHalalGyro",
            menuImageName: "NYHalalGyro",
            cuisineType: CuisineType.Mediterranean,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.NYHalalGyros.latitude, longitude: CLLocationCoordinate2D.NYHalalGyros.longitude)
        ),
        
        FoodTruck(
            name: "Mexi Cali",
            imageName: "MexiCali",
            menuImageName: "MexiCaliMenu",
            cuisineType: CuisineType.Mexican,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.MexiCali.latitude, longitude: CLLocationCoordinate2D.MexiCali.longitude)
        ),
        
        FoodTruck(
            name: "Crispy Mexican Food",
            imageName: "CrispyMexican",
            menuImageName: "CrispyMexicanMenu",
            cuisineType: CuisineType.Mexican,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.CrispyMexican.latitude, longitude: CLLocationCoordinate2D.CrispyMexican.longitude)
        ),
        
        FoodTruck(
            name: "Liam's Kitchen Daka",
            imageName: "LiamKitchen",
            menuImageName: "LiamKitchenMenu",
            cuisineType: CuisineType.Chinese,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.LiamKitchen.latitude, longitude: CLLocationCoordinate2D.LiamKitchen.longitude)
        ),
        
        FoodTruck(
            name: "Don Memo Tacos",
            imageName: "DonMemoTacos",
            menuImageName: "DonMemoTacosMenu",
            cuisineType: CuisineType.Mexican,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.DonMemoTacos.latitude, longitude: CLLocationCoordinate2D.DonMemoTacos.longitude)
        ),
        
        FoodTruck(
            name: "King's Halal Fry",
            imageName: "KingsHalalFry",
            menuImageName: "KingsHalalFryMenu",
            cuisineType: CuisineType.MiddleEastern,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.KingsHalalFry.latitude, longitude: CLLocationCoordinate2D.KingsHalalFry.longitude)
        ),
        
        FoodTruck(
            name: "UPenn Gyro",
            imageName: "UPennGyro",
            menuImageName: "UPennGyroMenu",
            cuisineType: CuisineType.MiddleEastern,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.UPennGyro.latitude, longitude: CLLocationCoordinate2D.UPennGyro.longitude)
        ),
        
        FoodTruck(
            name: "Caribbean Feast Restaurant Jamaican Dishes",
            imageName: "CaribbeanFeast",
            menuImageName: "CaribbeanFeastMenu",
            cuisineType: CuisineType.Jamaican,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.CarribbeanFeast.latitude, longitude: CLLocationCoordinate2D.CarribbeanFeast.longitude)
        ),
        
        FoodTruck(
            name: "Breakfast and Lunch Foodtruck",
            imageName: "BreakfastLunch",
            menuImageName: "BreakfastLunchMenu",
            cuisineType: CuisineType.Chinese,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.BreakfastLunch.latitude, longitude: CLLocationCoordinate2D.BreakfastLunch.longitude)
        ),
        
        
        FoodTruck(
            name: "Korean Food - Picnic Cupbap",
            imageName: "KoreanPicnic",
            menuImageName: "KoreanPicnicMenu",
            cuisineType: CuisineType.Korean,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.KoreanPicnic.latitude, longitude: CLLocationCoordinate2D.KoreanPicnic.longitude)
        ),
        
        FoodTruck(
            name: "Penn Halal Gyro",
            imageName: "PennHalal",
            menuImageName: "PennHalalMenu",
            cuisineType: CuisineType.MiddleEastern,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.PennHalal.latitude, longitude: CLLocationCoordinate2D.PennHalal.longitude)
        ),
        
        FoodTruck(
            name: "George's Lunch Truck",
            imageName: "GeorgeTruck",
            menuImageName: "GeorgeTruckMenu",
            cuisineType: CuisineType.American,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.GeorgeTruck.latitude, longitude: CLLocationCoordinate2D.GeorgeTruck.longitude)
        ),
        
        FoodTruck(
            name: "Kim's Oriental Food",
            imageName: "kims",
            menuImageName: "kimsMenu",
            cuisineType: CuisineType.Chinese,
            description: "A food truck, iconic.",
            location: CLLocation(latitude: CLLocationCoordinate2D.Kims.latitude, longitude: CLLocationCoordinate2D.Kims.longitude)
        ),
        
        
        
        
    ]
}


// Feel free to add more
enum CuisineType: String, Identifiable, CaseIterable, Hashable, Codable{

    case American, MiddleEastern, Mediterranean, Vietnamese, Chinese, Korean, Mexican, Jamaican
    
    var id: String {
        switch self {
        case .American: return "American"
        case .Vietnamese: return "Vietnamese"
        case .Chinese: return "Chinese"
        case .Korean: return "Korean"
        case .Mexican: return "Mexican"
        case .MiddleEastern: return "Middle Eastern"
        case .Mediterranean: return "Mediterranean"
        case .Jamaican: return "Jamaican"
        }
    }
    
}

extension FoodTruck {
    var foodCategories:[FoodType] {
        if self.name == "Lyn's Breakfast & Lunch" {
            return [.Breakfast, .Beef, .Chicken, .Beverages, .Others]
        } else if self.name == "Smoothie Truck Near Weitzman" {
            return [.Smoothie, .Others]
        } else if self.name == "Cheesesteak Food Truck Near Riepe" {
            return [.Breakfast, .Lunch, .Beverages, .ColdSandwiches, .Others]
        } else if self.name == "NY Gyro" {
            return [.Platter, .Sandwiches]
        } else if self.name == "Eagles Express" {
            return [.Baskets]
        } else if self.name == "Street Tacos" {
            return [.SpecialtyBurritos, .RegularBurritos, .Tacos, .Quesadillas, .Enchiladas, .EggBurritos, .Others]
        } else if self.name == "Mexi Cali" {
            return [.ClassicBurritos, .VegetarianBurritos, .Quesadillas, .BurritoBowls, .SpecialtyItems, .Enchiladas, .TacoPlatter]
        } else if self.name == "Crispy Mexican Food" {
            return [.RegularBurritos, .VegetarianBurritos, .Tacos, .Quesadillas]
        } else if self.name == "Liam's Kitchen Daka" {
            return [.RiceBowl, .SoupAppetizer, .DailySpecial, .FriedRice, .Drinks]
        } else if self.name == "Don Memo Tacos" {
            return [.RegularBurrito, .BreakfastBurrito, .Quesadillas, .Torta, .RegularTaco, .SpecialtyTaco, .BreakfastTaco, .Sides, .ProteinChoices]
        } else if self.name == "Penn Halal Gyro" {
            return [.Rice, .Gyro, .Sandwiches, .Salad, .Others, .Drink]
        } else if self.name == "George's Lunch Truck" {
            return [.Breakfast, .Sandwiches, .GrilledSandwiches, .Burgers, .Steaks, .Sides, .SpecialCombo, .Drink]
        } else if self.name == "Breakfast and Lunch Foodtruck" {
            return [.Lunch, .Vegetarian, .FriedRice, .Noodles]
        } else if self.name == "King's Halal Fry" {
            return [.Rice, .Gyro, .Salad, .Baskets, .Sides, .Others]
        } else if self.name == "Kim's Oriental Food" {
            return [.Appetizers, .Soup, .FriedRice, .Noodles, .Special, .Fish, .Teriyaki, .Mongolia, .SpecialTofu, .Lunch, .Drink]
        }
        
        switch self.cuisineType {
        case CuisineType.American:
            return []
        case CuisineType.Chinese:
            return []
        case CuisineType.Jamaican:
            return [.Lunch, .Sides, .Others]
        case CuisineType.Korean:
            return [.Lunch, .Sides, .Others]
        case CuisineType.Mediterranean:
            return [.Rice, .Gyro, .Salad, .Drink, .Others]
        case CuisineType.MiddleEastern:
            return [.Rice, .Combo,  .Gyro, .Sandwiches, .Salad, .Drink]
        case .Vietnamese:
            return [.BreakfastSandwich, .LunchSandwich, .RicePlatter, .Noodles, .Specials, .Drink]
        case CuisineType.Mexican:
            return []
        }
    }
}
