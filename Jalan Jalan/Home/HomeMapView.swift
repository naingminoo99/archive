//
//  HomeView.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI
import MapKit
import CoreLocation
import DataProvider
import SwiftData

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
    
    @Query private var places: [Place]
    @State private var selectedPlace: Place?
    
    var body: some View {
        @Bindable var router = router
        NavigationStack(path: $router.navPath) {
            @Bindable var gpm = gpm
            Map(position: $position, selection: $selectedPlace ,scope: jalanjalan) {
                UserAnnotation()
                ForEach(places) { place in
                    Marker(place.name, image: place.pinImageName, coordinate: place.coordinate.location)
                        .tint(place.suggestedPlaceType.foregroundColor)
                        .tag(place)
//                    Annotation(
//                        place.name,
//                        coordinate: place.coordinate.location,
//                        anchor: UnitPoint.init(x: 0, y: 0)) {
//                            Image("placeholder")
//                                .scaledToFit()
//                                .frame(width: 50, height: 50)
//                                .clipped()
//                                .shadow(radius: 0.5)
//                        }
//                        .tag(place)
                }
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
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button {
                        router.navigate(to: Routes.paaktoList)
                    } label : {
                        Label("All Dates", systemImage: "list.bullet.clipboard")
                    }
                }
                ToolbarItem(placement: .automatic) {
                    Button {
                        router.navigate(to: Routes.placeList)
                    } label : {
                        Label("All Places", systemImage: "map")
                    }
                }
            }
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
