//
//  HomeView.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import MapKit
import SwiftUI

struct HomeView: View {

    @State private var position: MapCameraPosition = .region(Coordinate2D.myRegion)

    var body: some View {
        Map(position: $position)
            .mapStyle(.standard)
            .mapControls {
              MapPitchToggle()
              MapUserLocationButton()
              MapCompass()
            }
    }
}

#Preview {
    AppTabView()
}
