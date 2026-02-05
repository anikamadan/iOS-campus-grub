//
//  campusgrubApp.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//

import SwiftUI

@main
struct campusgrubApp: App {
    @State private var locationManager = LocationManager()
    
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .environment(locationManager)
    }
}
