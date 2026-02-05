//
//  FavoritesView.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//

import SwiftUI

struct FavoritesView: View {
    @Environment(FavoriteViewModel.self) private var favoriteViewModel
    
    var body: some View {
        NavigationStack {
            if (favoriteViewModel.favoriteFoodTrucksArray.isEmpty) {
                ContentUnavailableView(
                    "No Favorites",
                    systemImage: "star",
                    description: Text("Look through some food trucks and add them to your favorites")
                )
            } else {
                ScrollView{
                    VStack(alignment: .center) {
                        Text("Can't Live Without...")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(.horizontal, 20)
                            .padding(.top, 20)
                            .padding(.bottom, 10)
                        
                        Divider()
                        
                        
                        // Loop for the favorited food truck
                        ForEach(favoriteViewModel.favoriteFoodTrucksArray) { foodTruck in
                            NavigationLink(destination: FoodTruckView(foodTruck: foodTruck)) {
                                VStack(alignment: .center) {
                                    // Image Info
                                    Image(foodTruck.imageName)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 400, height: 200)
                                        .cornerRadius(10)
                                        .shadow(radius: 3)
                                        .padding(.horizontal)
                                    
                                    // Restaurant info
                                    HStack {
                                        Text(foodTruck.name)
                                            .font(.headline)
                                        
                                    }
                                    .padding(.horizontal, 30)
                                    .padding(.top, 5)
                                    .padding(.bottom, 10)
                                }
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.vertical)
                }
            }
        }
    }
}

#Preview {
    let previewViewModel = FavoriteViewModel()
    return FavoritesView()
        .environment(previewViewModel)
}
