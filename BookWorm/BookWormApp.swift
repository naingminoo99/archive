//
//  BookWormApp.swift
//  BookWorm
//
//  Created by Ryan on 29/3/23.
//

import SwiftUI

@main
struct BookWormApp: App {
    
    @StateObject private var dataController = DataController()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, dataController.container.viewContext)
        }
    }
}
