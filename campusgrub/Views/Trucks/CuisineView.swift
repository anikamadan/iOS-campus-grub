//
//  CuisineView.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//

import SwiftUI

struct CuisineView: View {
    let cuisineViewModel: CuisineViewModel
    
    init(cuisineType: CuisineType) {
        self.cuisineViewModel = CuisineViewModel(cuisineType: cuisineType)
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .center) {
                    Text("\(cuisineViewModel.cuisineType) Food Trucks")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        .padding(.bottom, 10)
                    
                    Divider()

                    VStack(spacing: 20) {
                        ForEach(cuisineViewModel.foodTrucks) { truck in
                            NavigationLink(destination: FoodTruckView(foodTruck: truck)) {
                                VStack(alignment: .center) {
                                    // Image info
                                    Image(truck.imageName)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 375, height: 200)
                                        .cornerRadius(10)
                                        .shadow(radius: 3)
                                        .padding(.horizontal)
                                    
                                    // Restaurant info
                                    HStack {
                                        Text(truck.name)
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
    CuisineView(cuisineType: .American)
}
