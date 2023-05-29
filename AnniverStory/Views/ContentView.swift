//
//  ContentView.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "heart.text.square")
                }
            
            MemoriesView()
                .tabItem {
                    Label("Memories", systemImage: "photo.stack")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }

        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
