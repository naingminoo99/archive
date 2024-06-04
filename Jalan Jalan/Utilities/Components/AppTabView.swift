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
    @Environment(Router.self) private var router

    var body: some View {
        @Bindable var router = router
        TabView(selection: $selection) {
            NavigationStack(path: $router.navPath) {
                HomeMapView()
            }
            .tabItem { Tab.home.label }
            .tag(Tab.home)
            NavigationStack(path: $router.navPath) {
                PaaktoList()
            }
            .tabItem { Tab.list.label }
            .tag(Tab.list)
        }
    }
}

#Preview {
    AppTabView()
        .environment(GooglePlacesManager.shared)
        .environment(Router())
        .environment(ThemeManager())
}
