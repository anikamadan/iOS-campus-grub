//
//  LocationManager.swift
//  campusgrub
//
//  Created by Ren on 4/23/25.
//

import Foundation
import CoreLocation

@Observable
class LocationManager: NSObject, CLLocationManagerDelegate {
    let manager = CLLocationManager()
    var userLocation: CLLocation?
    
    var authorizationStatus: CLAuthorizationStatus?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.distanceFilter = 3
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let latest = locations.last else { return }
        userLocation = latest
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus

        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            manager.startUpdatingLocation()
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .denied, .restricted:
            print("Location access denied/restricted.")
        @unknown default:
            break
        }
    }
    
    // CLLocation calculates this in meters
    func distanceTo(_ target: CLLocation) -> CLLocationDistance? {
        guard let current = userLocation else { return nil }
        return current.distance(from: target)
    }
    
    // Changes to miles to better align with user perferance
    func distanceToInMiles(_ target: CLLocation) -> Double? {
        guard let distanceInMeters = distanceTo(target) else {return nil}
        return distanceInMeters * 0.000621371
    }
    
    func formattedDistance(_ target: CLLocation) -> String {
        guard let distanceInMeters = distanceTo(target) else { return "unknown distance" }
        
        let distanceInMiles = distanceInMeters * 0.000621371
        
        if distanceInMiles < 0.1 {
            // Round to nearest 10 feet to reduce jitter
            let feet = Int(distanceInMiles * 5280)
            let roundedFeet = (feet / 10) * 10
            return "\(roundedFeet) feet"
        } else {
            return String(format: "%.1f miles", distanceInMiles)
        }
    }


    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location error: \(error.localizedDescription)")
    }
}
