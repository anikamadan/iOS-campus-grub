//
//  HomeView.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//

import SwiftUI

struct HomeView: View {
    @State private var favoriteViewModel = FavoriteViewModel()
    @Environment(LocationManager.self) private var locationManager
    
    
    var body: some View {
        TabView {
            BrowseView()
                .tabItem {
                    Label("Browse", systemImage: "magnifyingglass")
                }
            MapView(mapViewModel: MapViewModel())
                .tabItem{
                    Label("Map", systemImage: "map")
                }
            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "star")
                }
        }
        .environment(favoriteViewModel)
    }
}

#Preview {
    let locationManager = LocationManager()
    
    HomeView()
        .environment(locationManager)
}
