//
//  GooglePlacesManager.swift
//  Jalan Jalan
//
//  Created by Ryan on 12/4/24.
//

import Swift
import SwiftUI
import GooglePlaces
import CoreLocation

struct SearchSuggestion: Identifiable {
    var id: String {
        self.identifier
    }
    
    let name: String
    let identifier: String
}

@Observable
class GooglePlacesManager {
    
    // MARK: Properties
    var suggestions: [SearchSuggestion] = []
    var selectedPlace: Location?
    
    static let shared = GooglePlacesManager()
    private let client = GMSPlacesClient.shared()
    
    // MARK: Methods
    enum GPMError: Error {
        case failedToFind
    }
    
    private init() {
        
    }
    
    static func setUp() {
        GMSPlacesClient.provideAPIKey("AIzaSyCWJAJwYBpf6OZCu5iUOT08BYxtVVK-NiA")
    }
    
    public func findPlaces(query: String) {
        let filter = GMSAutocompleteFilter()
        filter.types = []
        client.findAutocompletePredictions(
            fromQuery: query,
            filter: filter,
            sessionToken: nil) {
                results,
                error in
                guard let results = results,error == nil else {
                    return
                }
                let places: [SearchSuggestion] = results.compactMap {
                    SearchSuggestion(
                        name: $0.attributedFullText.string,
                        identifier: $0.placeID
                    )
                }
                self.suggestions = places
            }
    }
    
    func resolveLocation(for place: SearchSuggestion) {
        client.fetchPlace(
            fromPlaceID: place.identifier,
            placeFields: .all,
            sessionToken: nil
        ) {
            googlePlace,
            error in
            guard let googlePlace = googlePlace, error == nil else {
                return
            }
            DispatchQueue.main.async {
                self.selectedPlace = Location.init(objcPlace: googlePlace)
            }
        }
    }
    
//    func fetchImages(place: GMSPlace) {
//        client.loadPlacePhoto(<#T##photoMetadata: GMSPlacePhotoMetadata##GMSPlacePhotoMetadata#>, callback: <#T##GMSPlacePhotoImageResultCallback##GMSPlacePhotoImageResultCallback##(UIImage?, (any Error)?) -> Void#>)
//    }
}
