//
//  HomeView.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import MapKit
import SwiftUI

struct HomeMapView: View {
    
    // MARK: Properties
    @Environment(GooglePlacesManager.self) private var gpm
    @Environment(Router.self) private var router
    @State private var position: MapCameraPosition = .userLocation(fallback: .automatic)
    
    @State private var scene: MKLookAroundScene?

    @State var detent: PresentationDetent = .medium

    var body: some View {
        @Bindable var router = router
        NavigationStack(path: $router.navPath) {
            @Bindable var gpm = gpm
            Map(position: $position, selection: $gpm.selectedPlace) {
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
            .toolbarBackground(.hidden, for: .navigationBar)
    //        .toolbar {
    //            ToolbarItem(placement: .automatic) {
    //                Button {
    //                    router.navigate(to: Routes.list)
    //                } label : {
    //                    Label("All Places", systemImage: "list.bullet.clipboard")
    //                }
    //            }
    //        }
            .onChange(of: gpm.selectedPlace) { oldValue, newValue in
                if let coordinate = gpm.selectedPlace?.coordinate {
                    self.position = .camera(MapCamera(centerCoordinate: coordinate, distance: 500))
                }
            }
            /// Sheet
            .sheet(item: $gpm.selectedPlace, content: { location in
                GooglePlaceDetailsView(location)
                    .interactiveDismissDisabled()
                    .presentationDetents([.fraction(0.3), .medium, .large])
                    .presentationBackgroundInteraction(
                        .enabled(upThrough: .large)
                    )
                    .presentationBackground(.regularMaterial)
            })
            .sheet(isPresented: .constant(true)) {
                HomeSheetView()
                    .interactiveDismissDisabled()
                    .presentationDetents([.fraction(0.2), .medium, .large], selection: $detent)
                    .presentationBackgroundInteraction(
                        .enabled(upThrough: .large)
                    )
                    .presentationBackground(.regularMaterial)
            }
            .onAppear {
                CLLocationManager().requestWhenInUseAuthorization()
            }
            .withAppRouter()
        }
    }
}

#Preview {
    AppTabView()
        .withEnvironments()
}
