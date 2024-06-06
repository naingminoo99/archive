//
//  AppRegistry.swift
//  Jalan Jalan
//
//  Created by Ryan on 24/5/24.
//

import SwiftUI
import Combine

@MainActor
extension View {
    
    func withEnvironments() -> some View {
        environment(Router.init())
            .environment(GooglePlacesManager.shared)
    }


    func withAppRouter() -> some View {
        navigationDestination(for: Routes.self) { route in
            switch route {
            case .paaktoList:
                PaaktoList()
            case .placeList:
                PlacesList()
            case .addNew(let location):
                NewPaktoView(location)
            case .locationDetails(let location):
                GooglePlaceDetailsView(location)
            case .analytics:
                AnalyticsView()
            }
        }
    }
    
}
