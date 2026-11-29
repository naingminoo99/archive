//
//  Jalan_JalanApp.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI
import SwiftData
import DataProvider

@main
struct JalanJalan: App {
    
    // MARK: Properties
    @UIApplicationDelegateAdaptor private var appDelegate: AppDelegate
    @State private var router: Router
    @State private var theme: ThemeManager
    @State private var gpm: GooglePlacesManager
    let dataProvider = DataProvider.shared
    
    init() {
        GooglePlacesManager.setUp()
        self._router = State(initialValue: Router())
        self._theme = State(initialValue: ThemeManager())
        self._gpm = State(initialValue: GooglePlacesManager.shared)
    }
    
    
    var body: some Scene {
        WindowGroup {
            HomeMapView()
        }
        .environment(gpm)
        .environment(router)
        .environment(theme)
        .modelContainer(dataProvider.sharedModelContainer)
    }
}
