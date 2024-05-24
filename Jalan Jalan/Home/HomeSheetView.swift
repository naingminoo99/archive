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
    
    // Search
    @State private var searchText = ""
    @State private var showSearch = false

    var body: some View {
        NavigationStack {
            List {
                
            }
            /// Search Bar
            .searchable(text: $searchText, isPresented: $showSearch)
            .searchSuggestions {
                ForEach(gpm.suggestions) { suggestion in
                    Button {
                        gpm.selectedPlace = nil
                        gpm.resolveLocation(for: suggestion)
                        showSearch.toggle()
                    } label: {
                        Text(suggestion.name)
                    }
                }
            }
    //        .searchSuggestions {
    //            ForEach(gpm.suggestions) { suggestion in
    //                Text(suggestion.name)
    //                    .onTapGesture {
    //                        gpm.selectedPlace = nil
    //                        gpm.resolveLocation(for: suggestion)
    //                        showSearch.toggle()
    //                    }
    //            }
    //        }
            .onChange(of: searchText) {
                gpm.findPlaces(query: searchText)
            }
        }
    }
}

#Preview {
    HomeSheetView()
}
