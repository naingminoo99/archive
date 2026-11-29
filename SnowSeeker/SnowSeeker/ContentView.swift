//
//  ContentView.swift
//  SnowSeeker
//
//  Created by Ryan on 27/4/23.
//

import SwiftUI

extension View {
    
    @ViewBuilder func phoneOnlyView() -> some View {
        if UIDevice.current.userInterfaceIdiom == .phone {
            self.navigationViewStyle(.stack)
        } else {
            self
        }
    }
}

struct ContentView: View {

    let resorts : [Resort] = Bundle.main.decode("resorts.json")
    @StateObject private var favorites = Favourites()
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            List(filteredList) { resort in
                NavigationLink {
                    ResortView(resort: resort)
                } label: {
                    HStack {
                        Image(resort.country)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 40, height: 20)
                            .clipShape(RoundedRectangle(cornerRadius: 5))
                            .overlay (
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(lineWidth: 0.7)
                            )
                        VStack(alignment: .leading, content: {
                            Text(resort.name)
                                .font(.headline)
                            Text("\(resort.runs) runs")
                                .foregroundColor(.secondary)
                        })
                        
                        if favorites.contain(resort) {
                            Spacer()
                            Image(systemName: "star.circle.fill")
                                .foregroundColor(.indigo)
                        }
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        if favorites.contain(resort) {
                            Button {
                                favorites.remove(resort)
                            } label: {
                                Label("Remove from favourite", systemImage: "star.slash")
                            }
                            .tint(.red)
                        } else {
                            Button {
                                favorites.add(resort)
                            } label: {
                                Label("Add to favourite", systemImage: "star.fill")
                            }
                            .tint(.green)
                        }
                    }
                }
            }
            .navigationTitle("Resorts")
            .searchable(text: $searchText, placement: .automatic, prompt: "Search resort")
                
            WelcomeView()
        }
        .phoneOnlyView()
        .environmentObject(favorites)
    }
    
    var filteredList : [Resort] {
        if searchText.isEmpty {
            return resorts
        } else {
            return resorts.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
