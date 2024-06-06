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
    @State private var locationManager = LocationManager()
    @State private var position: MapCameraPosition = .userLocation(fallback: .automatic)
    
    @State private var scene: MKLookAroundScene?
    
    @State var detent: PresentationDetent = .medium
    
    // Search
    @State private var searchText = ""
    @State private var showSearch = false
    
    // Sheet
    @State private var sheetHeight: CGFloat = .zero
    
    @Query private var places: [Place]
    @State private var selectedPlace: Place?
    
    var body: some View {
        @Bindable var router = router
        NavigationStack(path: $router.navPath) {
            @Bindable var gpm = gpm
            Map(position: $position, selection: $selectedPlace ,scope: jalanjalan) {
                UserAnnotation()
                if let pin = gpm.selectedPlace {
                    Marker(pin.displayName ?? "", coordinate: pin.location)
                }
                ForEach(places) { place in
                    Marker(place.name, image: place.pinImageName, coordinate: place.coordinate.location)
                        .tint(place.suggestedPlaceType.foregroundColor)
                        .tag(place)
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
                if let coordinate = gpm.selectedPlace?.location {
                    self.position = .camera(MapCamera(centerCoordinate: coordinate, distance: 500))
                }
            }
            .onChange(of: locationManager.location, { oldValue, newValue in
                gpm.currentMapLocation = newValue
            })
            /// Sheet
            .sheet(item: $gpm.selectedPlace, onDismiss: {
                gpm.selectedPlace = nil
            }, content: { location in
                GooglePlaceDetailsView(location)
                    .interactiveDismissDisabled()
                    .presentationDetents([.fraction(0.3), .medium, .large])
                    .presentationBackgroundInteraction(
                        .disabled
                    )
                    .presentationBackground(.regularMaterial)
            })
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Menu {
                        Button("Dates", systemImage: "list.bullet.clipboard") {
                            router.navigate(to: Routes.paaktoList)
                        }
                        Button("Places", systemImage: "map") {
                            router.navigate(to: Routes.placeList)
                        }
                        Button("Analytics", systemImage: "chart.pie") {
                            router.navigate(to: Routes.analytics)
                        }
                    } label: {
                        Label("Options", systemImage: "ellipsis.circle")
                    }
                }
                
                ToolbarItem(placement: .topBarLeading) {
                    Button("Settings", systemImage: "gearshape") {
                        router.navigate(to: Routes.paaktoList)
                    }
                }

            }
            .onAppear {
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
