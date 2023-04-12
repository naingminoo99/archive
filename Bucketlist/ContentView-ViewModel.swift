//
//  ContentView-ViewModel.swift
//  Bucketlist
//
//  Created by Ryan on 12/4/23.
//

import Foundation
import MapKit

extension ContentView {
    @MainActor class ViewModel : ObservableObject {
        
        @Published var mapRegion = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 50, longitude: 0), span: MKCoordinateSpan(latitudeDelta: 25, longitudeDelta: 25))
        @Published var locations = [Location]()
        @Published var selectedLocation : Location?

        func addLocation() {
            let location = Location(id: UUID(), name: "New Location", description: "", latitude: mapRegion.center.latitude, longitude: mapRegion.center.longitude)
            locations.append(location)
        }
        
        func updateLocation (location : Location) {
            guard let selectedLocation = selectedLocation else { return }
            if let index = locations.firstIndex(of: selectedLocation) {
                locations[index] = location
            }
        }
    }
}
