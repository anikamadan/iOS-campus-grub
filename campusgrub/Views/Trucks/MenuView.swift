//
//  MenuView.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//

import SwiftUI

struct MenuView: View {
    let foodTruck: FoodTruck
    @State private var isImagePresented = false
    
    
    var body: some View {
        NavigationStack {
            ScrollView{
                VStack(alignment: .leading) {
                    Image(foodTruck.menuImageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 375, height: 400)
                        .cornerRadius(10)
                        .shadow(radius: 3)
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        .padding(.bottom, 10)
                        .padding(.horizontal)
                        .onTapGesture {
                            self.isImagePresented.toggle()
                        }
                    
                        .sheet(isPresented: $isImagePresented) {
                            Image(foodTruck.menuImageName)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }

                    Text("\(foodTruck.name)'s Menu")
                        .font(.title2)
                        .bold()
                        .padding(.horizontal, 30)
                        .padding(.vertical, 5)
                        .multilineTextAlignment(.leading)
                    
                    Text("Please note: Updated pricing as of April 2025 and we may not include all items.")
                        .font(.title3)
                        .padding(.horizontal, 30)
                        .foregroundColor(.secondary)
                    
                    
                    Divider()
                    
                    ForEach(foodTruck.foodCategories, id: \.self) { category in
                        FoodTypeView(foodType: category, foodTruck: foodTruck)
                            .padding()
                    }
                }
            }
        }
    }
}

struct FoodTypeView: View {
    let foodTypeViewModel: FoodTypeViewModel
    
    init(foodType: FoodType, foodTruck: FoodTruck) {
        self.foodTypeViewModel = FoodTypeViewModel(foodType: foodType, foodTruck: foodTruck)
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(foodTypeViewModel.foodType.displayName)
                .font(.title2)
                .fontWeight(.bold)
                .padding()
            
            if foodTypeViewModel.foods.isEmpty {
                Text("No \(foodTypeViewModel.foodType.displayName.lowercased()) available at this food truck")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 17.5)
            } else {
                ForEach(foodTypeViewModel.foods, id: \.name) { food in
                    FoodItemRowView(food: food)
                }
            }
        }
    }
}

struct FoodItemRowView: View {
    let food: Food
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(food.name)
                    .font(.headline)
                
                if let price = food.price {
                    Text(String(format: "$%.2f", price))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
            Spacer()
            
            if let imageName = food.imageName {
                Image(imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 60, height: 60)
                    .cornerRadius(5)
                    .padding(.trailing)
            }
        }
        .padding(.vertical, 15)
        .background(
            RoundedRectangle(cornerRadius: 5)
                .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                .shadow(radius: 2)
        )
        .padding(.horizontal)
    }
}


#Preview {
    let previewFoodTruck = FoodTruck.foodTrucks.first!
    MenuView(foodTruck: previewFoodTruck)
}
