//
//  HomeSheetView.swift
//  Jalan Jalan
//
//  Created by Ryan on 24/5/24.
//

import SwiftUI

struct HomeSheetView: View {
    
    // MARK: Properties
    @Environment(GooglePlacesManager.self) private var gpm
    @Environment(Router.self) private var router

//    @Binding var detent: PresentationDetent
    

    var body: some View {
        NavigationStack {
//            .listStyle(.plain)
            /// Search Bar
        }
    }
}

#Preview {
    HomeSheetView()
}
