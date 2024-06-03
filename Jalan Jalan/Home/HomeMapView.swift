//
//  HomeView.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI
import MapKit
import CoreLocation

struct HomeMapView: View {
    
    // MARK: Properties
    @Environment(GooglePlacesManager.self) private var gpm
    @Environment(Router.self) private var router
    @Namespace private var jalanjalan
    @State private var position: MapCameraPosition = .userLocation(fallback: .automatic)
    
    @State private var scene: MKLookAroundScene?

    @State var detent: PresentationDetent = .medium

    // Search
    @State private var searchText = ""
    @State private var showSearch = false

    var body: some View {
        @Bindable var router = router
        NavigationStack(path: $router.navPath) {
            @Bindable var gpm = gpm
            Map(position: $position/*, selection: $gpm.selectedPlace*/ ,scope: jalanjalan) {
                UserAnnotation()
//                if let selection = gpm.selectedPlace {
//                    Marker(coordinate: selection.coordinate) {
//                        Image(systemName: "mappin")
//                    }
//                    .tag(selection)
//                }
            }
            .mapStyle(.standard)
            .mapControls {
                MapPitchToggle()
                MapUserLocationButton()
                MapCompass()
            }
            .background(ignoresSafeAreaEdges: .top )
            .navigationBarTitleDisplayMode(.inline)
            .navigationTitle("Places")
//            .toolbarBackground(.visible, for: .navigationBar)
//            .toolbarBackground(.hidden, for: .navigationBar)
            .searchable(text: $searchText, isPresented: $showSearch)
            .searchSuggestions {
                ForEach(gpm.suggestions) { suggestion in
                    Button {
                        gpm.resolveLocation(for: suggestion)
                        showSearch.toggle()
                    } label: {
                        Text(suggestion.name)
                    }
                }
            }
            .onChange(of: searchText) {
                gpm.findPlaces(query: searchText)
            }
            .onChange(of: gpm.selectedPlace) { oldValue, newValue in
                if let coordinate = gpm.selectedPlace?.coordinate {
                    self.position = .camera(MapCamera(centerCoordinate: coordinate, distance: 500))
                }
            }
            /// Sheet
            .sheet(item: $gpm.selectedPlace, onDismiss: {
                gpm.selectedPlace = nil
            }, content: { location in
                GooglePlaceDetailsView(location)
                    .interactiveDismissDisabled()
                    .presentationDetents([.medium, .large])
                    .presentationBackgroundInteraction(
                        .enabled(upThrough: .large)
                    )
                    .presentationBackground(.regularMaterial)
            })
//            .sheet(isPresented: .constant(true)) {
//                HomeSheetView()
//                    .interactiveDismissDisabled()
//                    .presentationDetents([.fraction(0.2), .medium, .large], selection: $detent)
//                    .presentationBackgroundInteraction(
//                        .enabled(upThrough: .large)
//                    )
//                    .presentationBackground(.regularMaterial)
//            }
            .onAppear {
                CLLocationManager().requestWhenInUseAuthorization()
            }
            .withAppRouter()
        }
        .mapScope(jalanjalan)
    }
}

#Preview {
    AppTabView()
        .withEnvironments()
}
