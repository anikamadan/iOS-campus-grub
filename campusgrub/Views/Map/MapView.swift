//
//  MapView.swift
//  campusgrub
//
//  Created by happypoteito on 4/21/25.
//

import SwiftUI
import MapKit

struct MapView: View {
    @Environment(LocationManager.self) private var locationManager
    let mapViewModel: MapViewModel

    @Namespace var mapScope
    @State private var selectedTruck: FoodTruck?
    @State private var cameraPosition = MapCameraPosition.userLocation(
        followsHeading: true,
        fallback: MapCameraPosition.region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(
                    latitude: 39.952305,
                    longitude: -75.193703),
                span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
            )
        )
    )
    let defaultCoord = CLLocationCoordinate2D(
        latitude: 39.952305,
        longitude: -75.193703
    )
    @State private var path : [FoodTruck] = []

    


    var body: some View {
        NavigationStack(path: $path) {
            ZStack(alignment: .topTrailing) {
                Map(position: $cameraPosition,
                    bounds: nil,
                    interactionModes: .all,
                    selection: $selectedTruck,
                    scope: mapScope
                    
                ) {
                    ForEach(mapViewModel.foodTrucks) { truck in
                        Marker(truck.name, coordinate: truck.location.coordinate)
                            .tag(truck)
                    }
                    if let userCoord = locationManager.userLocation {
                        MapCircle(center: userCoord.coordinate, radius: 1609)
                            .foregroundStyle(.blue.opacity(0.1))
                        
                        UserAnnotation()
                    }
                }
                
                .edgesIgnoringSafeArea(.top)

                // TODO: filter button for types of trucks?
                // check w phone and make sure works irl
                VStack {
                    Menu {
                        Button("All") { mapViewModel.filterBy = nil }
                        ForEach(CuisineType.allCases, id: \.self) { cuisine in
                            Button(cuisine.id) { mapViewModel.filterBy = cuisine }
                        }
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                            .font(.title2)
                            .padding()
                            .background(Circle().fill(.white))
                            .foregroundColor(.blue)
                            .shadow(radius: 4)
                    }
                    
                    Button {
                        if let coord = locationManager.userLocation?.coordinate {
                            cameraPosition = .userLocation(
                                followsHeading: false,
                                fallback: .region(
                                    MKCoordinateRegion(
                                        center: coord,
                                        span: MKCoordinateSpan(latitudeDelta: 0.002, longitudeDelta: 0.002)
                                    )
                                )
                            )
                        }
                    } label: {
                        Image(systemName: "location.fill")
                            .font(.title2)
                            .padding()
                            .background(Circle().fill(.white))
                            .foregroundColor(.blue)
                            .shadow(radius: 4)
                    }
                    .padding()
                    
                    Spacer()
                    if let truck = selectedTruck {
                        NavigationLink(destination: FoodTruckView(foodTruck: truck)) {
                            Label("View Truck", systemImage: "chevron.right")
                                .padding()
                                .background(Capsule().fill(.blue))
                                .foregroundColor(.white)
                        }
                    }
                }
                .padding()
                .onChange(of: mapViewModel.filterBy, {                mapViewModel.filterFoodTrucksByCuisine()
                })
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    let locationManager = LocationManager()
    let mapViewModel = MapViewModel()
    
    MapView(mapViewModel: mapViewModel)
        .environment(locationManager)
}
