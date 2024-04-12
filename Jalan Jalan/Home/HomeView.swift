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
    @Environment(GooglePlacesManager.self) private var gpm
    @Environment(Router.self) private var router
    @State private var position: MapCameraPosition = .userLocation(fallback: .automatic)
    
    // Search
    @State private var searchText = ""
    @State private var showSearch = false

    // SHEET
    @State var selectedDetent: PresentationDetent = .fraction(0.3)
    @State private var isSheetPresented: Bool = true
    
    @State private var scene: MKLookAroundScene?

    var body: some View {
        @Bindable var googleplaceManager = gpm
        Map(position: $position, selection: $googleplaceManager.selectedPlace) {
            UserAnnotation()
            if let selection = gpm.selectedPlace {
                Marker(coordinate: selection.coordinate) {
                    Image(systemName: "mappin")
                }
                .tag(selection)
            }
        }
        .mapStyle(.standard)
        .mapControls {
            MapPitchToggle()
            MapUserLocationButton()
            MapCompass()
        }
        .background(ignoresSafeAreaEdges: .top )
//        .onChange(of: googleplaceManager.selectedPlace) {
//            isSheetPresented = googleplaceManager.selectedPlace == nil
//        }
//        .onChange(of: searchResults) {
//            if let firstResult = searchResults.first, searchResults.count == 1 {
//                selectedLocation = firstResult
//            }
//        }
//        .sheet(isPresented: $isSheetPresented) {
//            SheetView()
//                .presentationDetents([.fraction(0.3), .large], selection: $selectedDetent)
//        }
        .navigationTitle("Places")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(.ultraThinMaterial, for: .navigationBar)
        /// Search Bar
        .searchable(text: $searchText, isPresented: $showSearch)
        .searchSuggestions {
            ForEach(gpm.suggestions) { suggestion in
                Text(suggestion.name)
                    .onTapGesture {
                        gpm.resolveLocation(for: suggestion)
                    }
//                    .searchCompletion(suggestion.name)
            }
        }
        .onChange(of: searchText) {
            gpm.findPlaces(query: searchText)
        }
//        .onSubmit(of: .search) { // 1
//            print("submit")
//            gpm.resolveLocation(for: <#T##SearchSuggestion#>)
//        }
        .onAppear {
            CLLocationManager().requestWhenInUseAuthorization()
        }
    }
}

#Preview {
    AppTabView()
}
