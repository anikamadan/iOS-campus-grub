//
//  BrowseView.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//
// The following are just Lily's personal design.
// Feel free to modify it if needed.
//
import SwiftUI
struct BrowseView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text("What's on your mind today?")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 10)
                
                Divider()
                ScrollView {
                    ZStack(alignment: .leading) {
                        VStack(spacing: 25) {
                            FoodCategoryRow(text: "Feelin American...", emoji: "🌭", cuisineType: CuisineType.American, image: "american")
                            FoodCategoryRow(text: "Feelin Middle Eastern...", emoji: "🧆", cuisineType: CuisineType.MiddleEastern, image: "middleeastern")
                            FoodCategoryRow(text: "Feelin Mediterranean...", emoji: "🥙", cuisineType: CuisineType.Mediterranean, image: "mediterranean")
                            FoodCategoryRow(text: "Feelin Vietnamese...", emoji: "🍲", cuisineType: CuisineType.Vietnamese, image: "vietnamese")
                            FoodCategoryRow(text: "Feelin Chinese...", emoji: "🥠", cuisineType: CuisineType.Chinese, image: "chinese")
                            FoodCategoryRow(text: "Feelin Korean...", emoji: "🥟", cuisineType: CuisineType.Korean, image: "korean")
                            FoodCategoryRow(text: "Feelin Mexican...", emoji: "🌮", cuisineType: CuisineType.Mexican, image: "mexican")
                            FoodCategoryRow(text: "Feelin Jamaican...", emoji: "🇯🇲", cuisineType: CuisineType.Jamaican, image: "jamaican")
                        }
                        .padding(.vertical, 20)
                    }
                }
                
                Spacer()
            }
        }
    }
}

// TODO: modify each category so it looks aestically better
struct FoodCategoryRow: View {
    let text: String
    let emoji: String
    let cuisineType: CuisineType
    let image: String
    
    var body: some View {
        NavigationLink(destination: CuisineView(cuisineType: cuisineType)) {
            VStack {
                Image(image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(height: 200)
                    .cornerRadius(15)
                    .shadow(radius: 3)
                    .padding(.horizontal)
                
                HStack {
                    Text(text)
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding()
                        .foregroundColor(.primary)
                    
                    Spacer()
                    
                    Text(emoji)
                        .font(.title)
                        .padding(.trailing, 30)
                }
                .padding(.vertical, 8)
                .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
        }
    }
}

#Preview {
    BrowseView()
}
