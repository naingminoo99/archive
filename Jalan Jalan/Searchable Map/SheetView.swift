//
//  SheetView.swift
//  Jalan Jalan
//
//  Created by Ryan on 11/4/24.
//

import SwiftUI
import MapKit

struct SheetView: View {
    @State private var googlePlaceManager: GooglePlacesManager = GooglePlacesManager.shared
    @State private var locationService = LocationService(completer: .init())
    @State private var search: String = ""
    @Binding var searchResults: [SearchResult]

    var body: some View {
        VStack {
            HStack {
                Image(systemName: "magnifyingglass")
                TextField("Search for a restaurant", text: $search)
                    .autocorrectionDisabled()
                    // 2
                    .onSubmit {
                        Task {
                            searchResults = (try? await locationService.search(with: search)) ?? []
                        }
                    }
            }
            .modifier(TextFieldGrayBackgroundColor())

            Spacer()

            List {
                ForEach(googlePlaceManager.places, id: \.identifier) { place in
//                    Button(action: { didTapOnCompletion(completion) }) {
//                        VStack(alignment: .leading, spacing: 4) {
//                            Text(completion.title)
//                                .font(.headline)
//                                .fontDesign(.rounded)
//                            Text(completion.subTitle)
//                            // What can we show?
//                            if let url = completion.url {
//                                Link(url.absoluteString, destination: url)
//                                    .lineLimit(1)
//                            }
//                        }
//                    }
                    Text(place.name)
                        .font(.headline)
                        .fontDesign(.rounded)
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

    // 4
    private func didTapOnCompletion(_ completion: SearchCompletions) {
        Task {
            if let singleLocation = try? await locationService.search(with: "\(completion.title) \(completion.subTitle)").first {
                searchResults = [singleLocation]
            }
        }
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
    SheetView(searchResults: .constant([SearchResult]()))
}
