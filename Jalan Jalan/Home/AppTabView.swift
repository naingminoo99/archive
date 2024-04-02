//
//  AppTabView.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI

enum Tab: Int, CaseIterable {
    case home = 0
    case list = 1
    
    @ViewBuilder
    var label: some View {
        switch self {
        case .home:
            Label("Home", systemImage: "map")
        case .list:
            Label("List", systemImage: "list.bullet")
        }
    }
}

struct AppTabView: View {
    
    @State private var selection: Tab = .home
    
    var body: some View {
        TabView(selection: $selection) {
            HomeView()
                .tabItem { Tab.home.label }
                .tag(Tab.home)
            PaaktoList()
                .tabItem { Tab.list.label }
                .tag(Tab.list)
        }
    }
}

#Preview {
    AppTabView()
}
