//
//  AnniverStoryApp.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import SwiftUI

@main
struct AnniverStoryApp: App {
    
    let appData = Together()
    
    var body: some Scene {
        WindowGroup {
            
            // New State
            if(appData.isEmpty){
                WelcomeView()
            }
            
            // Has Data
            else {
                ContentView()
                    .environmentObject(appData)
            }
        }
    }
}
