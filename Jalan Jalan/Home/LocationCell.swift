//
//  LocationCell.swift
//  Jalan Jalan
//
//  Created by Ryan on 3/6/24.
//

import SwiftUI
import MapKit

struct LocationCell: View {
    
    let location: Location
    @State private var position: MapCameraPosition
    
    init(_ location: Location) {
        self.location = location
        self.position = .camera(MapCamera(centerCoordinate: location.coordinate, distance: 500))
    }
    
    var body: some View {
        VStack(spacing: 5) {
            Text(location.name ?? "NA")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            Text(location.formattedAddress ?? "NA")
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Map(position: $position) {
                Marker(coordinate: location.coordinate) {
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
    LocationCell(Location.dummy)
}
