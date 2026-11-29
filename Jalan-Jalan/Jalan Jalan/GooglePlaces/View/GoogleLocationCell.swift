//
//  LocationCell.swift
//  Jalan Jalan
//
//  Created by Ryan on 3/6/24.
//

import SwiftUI
import MapKit

struct GoogleLocationCell: View {
    
    let location: GooglePlaceModel
    @State private var position: MapCameraPosition
    
    init(_ location: GooglePlaceModel) {
        self.location = location
        self.position = .camera(MapCamera(centerCoordinate: location.location, distance: 500))
    }
    
    var body: some View {
        VStack(spacing: 5) {
            Text(location.displayName ?? "NA")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            Text(location.formattedAddress ?? "NA")
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Map(position: $position) {
                Marker(coordinate: location.location) {
                    Image(systemName: "mappin")
                }
            }
            .allowsHitTesting(false)
            .mapStyle(.standard)
            .frame(height: 100)
        }
    }
}

#Preview {
    GoogleLocationCell(GooglePlaceModel.dummy)
}
