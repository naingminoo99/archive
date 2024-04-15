//
//  Jalan_JalanApp.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI
import SwiftData

@main
struct JalanJalan: App {
    
    // MARK: Properties
    @UIApplicationDelegateAdaptor private var appDelegate: AppDelegate
    @State private var router: Router
    @State private var theme: ThemeManager
    @State private var gpm: GooglePlacesManager

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Paakto.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    init() {
        GooglePlacesManager.setUp()
        self._router = State(initialValue: Router())
        self._theme = State(initialValue: ThemeManager())
        self._gpm = State(initialValue: GooglePlacesManager.shared)
    }
    

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.navPath) {
                HomeView()
            }
        }
        .environment(gpm)
        .environment(router)
        .environment(theme)
        .modelContainer(sharedModelContainer)
    }
}
