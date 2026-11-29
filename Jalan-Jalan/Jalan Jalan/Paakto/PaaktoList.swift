//
//  ContentView.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI
import SwiftData
import DataProvider

struct PaaktoList: View {
    
    @Environment(Router.self) private var router
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Paakto]
    
    // Search
    @State private var searchText = ""
    @State private var showSearch = false
    
    // Filtered
    var body: some View {
        @Bindable var router = router
        List {
            ForEach(items) { item in
                PaaktoCell(item)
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
                if items.isEmpty {
                    if searchText.isEmpty {
                        ContentUnavailableView(
                            "No Entry",
                            systemImage: "questionmark.folder",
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
        .navigationTitle("Dates")
        .navigationBarTitleDisplayMode(.inline)
        /// Search Bar
        .searchable(text: $searchText, isPresented: $showSearch)
        
    }
    
    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    let dataProvider = DataProvider()
    return PaaktoList()
        .withEnvironments()
        .modelContainer(dataProvider.previewContainer)
}
