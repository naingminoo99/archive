//
//  HomeView.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import MapKit
import SwiftUI

struct HomeView: View {
    
    // MARK: Properties
    
    @State private var position: MapCameraPosition = .userLocation(fallback: .automatic)
    // Search
    @State private var searchText = ""
    @State private var showSearch = false
    
    // MARK: Views

    var body: some View {
        NavigationStack {
            Map(position: $position) {
                UserAnnotation()
            }
            .mapStyle(.standard)
            .mapControls {
                MapPitchToggle()
                MapUserLocationButton()
                MapCompass()
            }
            .navigationTitle("Places")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(.ultraThinMaterial, for: .navigationBar)
            /// Search Bar
            .searchable(text: $searchText, isPresented: $showSearch)
            .onAppear {
                CLLocationManager().requestWhenInUseAuthorization()
            }
        }
    }
}

#Preview {
    AppTabView()
}
