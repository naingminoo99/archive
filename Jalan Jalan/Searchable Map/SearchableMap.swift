//
//  SearchableMap.swift
//  Jalan Jalan
//
//  Created by Ryan on 11/4/24.
//

import SwiftUI
import MapKit

struct SearchableMap: View {
    
    @Environment(GooglePlacesManager.self) private var gpm
    @State private var position = MapCameraPosition.userLocation(fallback: .automatic)
    @State private var isSheetPresented: Bool = true

    @State private var scene: MKLookAroundScene?

    var body: some View {
        @Bindable var googleplaceManager = gpm
        Map(position: $position, selection: $googleplaceManager.selectedPlace) {
            if let selection = gpm.selectedPlace {
                Marker(coordinate: selection.coordinate) {
                    Image(systemName: "mappin")
                }
                .tag(selection)
            }
        }
        .environment(gpm)
        .overlay(alignment: .bottom) {
//            if selectedLocation != nil {
//                LookAroundPreview(scene: $scene, allowsNavigation: false, badgePosition: .bottomTrailing)
//                    .frame(height: 150)
//                    .clipShape(RoundedRectangle(cornerRadius: 12))
//                    .safeAreaPadding(.bottom, 40)
//                    .padding(.horizontal, 20)
//            }
        }
        .background(ignoresSafeAreaEdges: .top )
        .onChange(of: googleplaceManager.selectedPlace) {
            isSheetPresented = googleplaceManager.selectedPlace == nil
        }
//        .onChange(of: searchResults) {
//            if let firstResult = searchResults.first, searchResults.count == 1 {
//                selectedLocation = firstResult
//            }
//        }
        .sheet(isPresented: $isSheetPresented) {
            SheetView()
        }
    }
}

#Preview {
    SearchableMap()
}
