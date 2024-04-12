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
    @State private var router: Router = .init()
    @State private var theme: ThemeManager = .init()
    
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

    var body: some Scene {
        WindowGroup {
            AppTabView()
        }
        .environment(router)
        .environment(theme)
        .modelContainer(sharedModelContainer)
    }
}
