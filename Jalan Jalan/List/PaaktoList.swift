//
//  ContentView.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI
import SwiftData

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
        NavigationStack(path: $router.navPath) {
            List {
                ForEach(items) { item in
                    Text(item.note)
                }
                .onDelete(perform: deleteItems)
            }
            .overlay {
                ZStack {
                    if items.isEmpty {
                        if searchText.isEmpty {
                            ContentUnavailableView("No Entry",systemImage: "wind",description: Text("Click the plus icon to create new entry"))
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
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                }
            }
            .navigationTitle("Dates")
            .navigationBarTitleDisplayMode(.inline)
            /// Search Bar
            .searchable(text: $searchText, isPresented: $showSearch)
            .navigationDestination(for: Routes.self) { route in
                NewPaktoView()
            }
        }
    }

    private func addItem() {
        withAnimation {
//            let newItem = Paakto()
//            modelContext.insert(newItem)
            router.navigate(to: Routes.addNew)
        }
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
    PaaktoList()
        .environment(Router.init())
        .modelContainer(for: Paakto.self, inMemory: true)
}
