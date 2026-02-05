//
//  FoodTruckView.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//

import SwiftUI
import MapKit

struct FoodTruckView: View {
    let foodTruck: FoodTruck
    @Environment(FavoriteViewModel.self) private var favoriteViewModel
    @Environment(LocationManager.self) private var locationManager
    
    var body: some View {
        ScrollView{
            VStack(alignment: .center, spacing: 5) {
                Image(foodTruck.imageName)
                    .resizable()
                    .frame(maxWidth: .infinity)
                    .frame(height: 300)
                    .cornerRadius(30)
                    .padding()
                    .shadow(radius: 3)
                
                
                HStack{
                    Text(foodTruck.name)
                        .font(.title)
                        .padding(.leading)
                        .multilineTextAlignment(.leading)
                        .bold()
                    
                    Spacer()
                    Button(action: {
                        favoriteViewModel.toggleFavorite(foodTruck: foodTruck)
                    }) {
                        Image(systemName: favoriteViewModel.isFavorited(foodTruck: foodTruck) ? "star.fill" : "star")
                            .foregroundStyle(favoriteViewModel.isFavorited(foodTruck: foodTruck) ? .yellow : .gray)
                            .padding()
                    }
                    
                }
                
                Text(foodTruck.description)
                    .padding()
                
                // address section
                VStack(alignment: .leading, spacing: 5) {
                    Text("Address")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    HStack {
                        Text("You are \(locationManager.formattedDistance(foodTruck.location)) (direct distance) away")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Spacer()
                        
                        Button(action: {
                            let destinationMapItem: MKMapItem = MKMapItem(placemark: MKPlacemark(coordinate: foodTruck.location.coordinate))
                            let launchOptions: [String: Any] = [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeWalking]
                            MKMapItem.openMaps(with: [destinationMapItem], launchOptions: launchOptions)
                        }) {
                            HStack {
                                Text("Direction")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(.white)
                                
                                Image(systemName: "play.fill")
                                    .font(.caption)
                                    .foregroundStyle(.white)
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 8)
                            .background(Color.blue)
                            .cornerRadius(20)
                            .shadow(radius: 3)
                        }
                    }
                }
                .padding()
                
                
                // Menu section
                VStack(alignment: .leading, spacing: 5) {
                    Text("Menu")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    HStack {
                        Text("Click to see the menu")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Spacer()
                        
                        NavigationLink(destination: MenuView(foodTruck: foodTruck)) {
                            HStack {
                                Text("Menu")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(.white)
                                
                                Image(systemName: "play.fill")
                                    .font(.caption)
                                    .foregroundStyle(.white)
                            }
                            .padding(.horizontal, 30)
                            .padding(.vertical, 8)
                            .background(Color.blue)
                            .cornerRadius(20)
                            .shadow(radius: 3)
                        }
                    }
                }
                .padding()
                
                Spacer()
            }
        }
    }
}

#Preview {
    let locationManager = LocationManager()
    let previewFoodTruck = FoodTruck.foodTrucks.first!
    let previewFavorite = FavoriteViewModel()
    FoodTruckView(foodTruck: previewFoodTruck)
        .environment(previewFavorite)
        .environment(locationManager)
        
}
