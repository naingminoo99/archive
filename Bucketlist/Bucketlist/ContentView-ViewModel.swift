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
        @Published var locations : [Location]
        @Published var selectedLocation : Location?

        let savePath = FileManager.documentDirectory.appendingPathComponent("SavedPlaces")
        
        init() {
            do {
                let data = try Data(contentsOf: savePath)
                locations = try JSONDecoder().decode([Location].self, from: data)
            } catch {
                locations = []
            }
        }
        
        func save() {
            do {
                let data = try JSONEncoder().encode(locations)
                try data.write(to: savePath, options: [.atomicWrite, .completeFileProtection])
            } catch {
                print("Unable to save Locations.")
            }
        }
        
        func addLocation() {
            let location = Location(id: UUID(), name: "New Location", description: "", latitude: mapRegion.center.latitude, longitude: mapRegion.center.longitude)
            locations.append(location)
            save()
        }
        
        func updateLocation (location : Location) {
            guard let selectedLocation = selectedLocation else { return }
            if let index = locations.firstIndex(of: selectedLocation) {
                locations[index] = location
                save()
            }
        }
    }
}
