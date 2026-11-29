//
//  PlacesList.swift
//  Jalan Jalan
//
//  Created by Ryan on 4/6/24.
//

import SwiftUI

import SwiftUI
import SwiftData
import DataProvider

struct PlacesList: View {
    
    @Environment(Router.self) private var router
    @Environment(\.modelContext) private var modelContext
    @Query private var places: [Place]

    // Search
    @State private var searchText = ""
    @State private var showSearch = false
    
    // Filtered
    var body: some View {
        @Bindable var router = router
        List {
            ForEach(places) { place in
                Text(place.name)
                    .listRowSeparator(.hidden, edges: .all)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets(top: 7.5, leading: 10, bottom: 7.5, trailing: 10))
            }
            .onDelete(perform: deleteItems)
        }
        .listStyle(.plain)
        .background(.backgroundUniform)
        .overlay {
            ZStack {
                if places.isEmpty {
                    if searchText.isEmpty {
                        ContentUnavailableView(
                            "No Entry",
                            systemImage: "map",
                            description: Text(
                                "Click the plus icon to create new entry"
                            )
                        )
                    } else {
                        ContentUnavailableView.search(text: searchText)
                    }
                }
            }
            
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                EditButton()
            }
            ToolbarItem {
                Button(action: {}) {
                    Label("Add Item", systemImage: "plus")
                }
            }
        }
        .navigationTitle("Places")
        .navigationBarTitleDisplayMode(.inline)
        /// Search Bar
        .searchable(text: $searchText, isPresented: $showSearch)
        
    }
    
    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(places[index])
            }
        }
    }
}

#Preview {
    let dataProvider = DataProvider()
    return PlacesList()
        .withEnvironments()
        .modelContainer(dataProvider.previewContainer)
}
