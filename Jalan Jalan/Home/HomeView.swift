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
    
    // Selection
    @State private var selectedPlace: Location?

    // Search
    @State private var searchText = ""
    @State private var showSearch = false
    
    @State private var scene: MKLookAroundScene?

    var body: some View {
        @Bindable var gpm = gpm
        Map(position: $position, selection: $selectedPlace) {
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
        .navigationTitle("Places")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(.ultraThinMaterial, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                Button {
                    router.navigate(to: Routes.list)
                } label : {
                    Label("All Places", systemImage: "list.bullet.clipboard")
                }
            }
        }
        /// Search Bar
        .searchable(text: $searchText, isPresented: $showSearch)
        .searchSuggestions {
            ForEach(gpm.suggestions) { suggestion in
                Text(suggestion.name)
                    .onTapGesture {
                        gpm.resolveLocation(for: suggestion)
                        showSearch.toggle()
                    }
            }
        }
        .onChange(of: searchText) {
            gpm.findPlaces(query: searchText)
        }
        .onChange(of: gpm.selectedPlace) {
            if let coordinate = gpm.selectedPlace?.coordinate {
                self.position = .camera(MapCamera(centerCoordinate: coordinate, distance: 500))
            }
        }
        /// Sheet
        .sheet(item: $selectedPlace, onDismiss: {
            
        }, content: { location in
            GooglePlaceDetailsView(location)
                .interactiveDismissDisabled()
                .presentationDetents([.fraction(0.3), .medium, .large])
                .presentationBackgroundInteraction(
                    .enabled(upThrough: .large)
                )
                .presentationBackground(.regularMaterial)
        })

        .navigationDestination(for: Routes.self) { route in
            switch route {
            case .list:
                PaaktoList()
            case .addNew:
                NewPaktoView()
//            default:
//                ContentUnavailableView("Error", image: "warning")
            }
        }
        .onAppear {
            CLLocationManager().requestWhenInUseAuthorization()
        }
    }
}

#Preview {
    AppTabView()
}
