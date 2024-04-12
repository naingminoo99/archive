//
//  SheetView.swift
//  Jalan Jalan
//
//  Created by Ryan on 11/4/24.
//

import SwiftUI
import MapKit

struct SheetView: View {
    @Environment(GooglePlacesManager.self) private var googlePlaceManager
    @State private var search: String = ""

    var body: some View {
        VStack {
            HStack {
                Image(systemName: "magnifyingglass")
                TextField("Search for a restaurant", text: $search)
                    .autocorrectionDisabled()
                    .onSubmit {
                        googlePlaceManager.findPlaces(query: search)
                    }
            }
            .modifier(TextFieldGrayBackgroundColor())

            Spacer()

            List {
                ForEach(googlePlaceManager.suggestions) { place in
                    Text(place.name)
                        .font(.headline)
                        .fontDesign(.rounded)
                        .onTapGesture {
                            googlePlaceManager.resolveLocation(for: place)
                        }
                    .listRowBackground(Color.clear)
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
        .onChange(of: search) {
            googlePlaceManager.findPlaces(query: search)
        }
        .padding()
        .interactiveDismissDisabled()
        .presentationDetents([.height(200), .large])
        .presentationBackground(.regularMaterial)
        .presentationBackgroundInteraction(.enabled(upThrough: .large))
    }
}

struct TextFieldGrayBackgroundColor: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(12)
            .background(.gray.opacity(0.1))
            .cornerRadius(8)
            .foregroundColor(.primary)
    }
}

#Preview {
    SheetView()
        .environment(GooglePlacesManager.shared)
        .environment(Router())
        .environment(ThemeManager())
}
