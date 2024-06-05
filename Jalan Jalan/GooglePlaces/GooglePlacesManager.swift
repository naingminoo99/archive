//
//  GooglePlacesManager.swift
//  Jalan Jalan
//
//  Created by Ryan on 12/4/24.
//

import Swift
import SwiftUI
import GooglePlacesSwift
import CoreLocation

struct SearchSuggestion: Identifiable {
    var id: String {
        self.identifier
    }
    
    let name: String
    let identifier: String
}

@Observable @MainActor
class GooglePlacesManager {
    
    // MARK: Properties
    var suggestions: [SearchSuggestion] = []
    var selectedPlace: GooglePlaceModel?
    var currentMapLocation: CLLocation = CLLocation()
    
    static let shared = GooglePlacesManager()
    private let client: PlacesClient
    
    // MARK: Methods
    enum GPMError: Error {
        case failedToFind
    }
    
    private init() {
        self.client = PlacesClient.shared
    }
    
    static func setUp() {
        _ = PlacesClient.provideAPIKey("AIzaSyCWJAJwYBpf6OZCu5iUOT08BYxtVVK-NiA")
    }
    
    //    public func findPlaces(query: String) {
    //        let filter = GMSAutocompleteFilter()
    //        filter.types = []
    //        filter.locationBias = GMSPlaceCircularLocationOption(CLLocationCoordinate2D(latitude: 1.290270, longitude: 103.851959), CLLocationDistance(10))
    //        client.findAutocompletePredictions(
    //            fromQuery: query,
    //            filter: filter,
    //            sessionToken: nil) {
    //                results,
    //                error in
    //                guard let results = results,error == nil else {
    //                    return
    //                }
    //                let places: [SearchSuggestion] = results.compactMap {
    //                    SearchSuggestion(
    //                        name: $0.attributedFullText.string,
    //                        identifier: $0.placeID
    //                    )
    //                }
    //                DispatchQueue.main.async {
    //                    self.suggestions = places
    //                }
    //            }
    //    }
    //
    //    func resolveLocation(for place: SearchSuggestion) {
    //        client.fetchPlace(
    //            fromPlaceID: place.identifier,
    //            placeFields: .all,
    //            sessionToken: nil
    //        ) {
    //            googlePlace,
    //            error in
    //            guard let googlePlace = googlePlace, error == nil else {
    //                return
    //            }
    //            DispatchQueue.main.async {
    //                self.selectedPlace = GooglePlaceModel.init(objcPlace: googlePlace)
    //                self.suggestions = []
    //            }
    //        }
    //    }
    
    public func findPlaces(query: String) {
        Task {
            do {
                let results = try await self.findPlaces(query: query)
                let places: [SearchSuggestion] = results.compactMap { suggestion in
                    if case let .place(placeSuggestion) = suggestion {
                        return SearchSuggestion(name: placeSuggestion.legacyAttributedPrimaryText.string, identifier: placeSuggestion.placeID)
                    }
                    return nil
                }
                DispatchQueue.main.async {
                    self.suggestions = places
                }
            } catch(let error) {
                print(error.localizedDescription)
            }
        }
    }
    
    func resolveLocation(for place: SearchSuggestion) {
        Task {
            do {
                let place = try await self.retrieveLocation(for: place.identifier)
                DispatchQueue.main.async {
                    self.selectedPlace = GooglePlaceModel(from: place)
                }
            } catch(let error) {
                print(error.localizedDescription)
            }
        }
    }
    
    
    // MARK: HELPERS
    
    public func findPlaces(query: String) async throws -> [GooglePlacesSwift.AutocompleteSuggestion] {
        let filter = AutocompleteFilter(origin: currentMapLocation)
        
        let autocompleteRequest = AutocompleteRequest(query: query, filter: filter)
        switch await client.fetchAutocompleteSuggestions(with: autocompleteRequest) {
        case .success(let autocompleteSuggestions):
            return autocompleteSuggestions
        case .failure(let placesError):
            throw placesError
        }
    }

    func retrieveLocation(for placeID: String) async throws -> GooglePlacesSwift.Place {
        // A hotel in Saigon with an attribution.
        let fetchPlaceRequest = FetchPlaceRequest(
            placeID: placeID,
            placeProperties: [.all]
        )
        switch await client.fetchPlace(with: fetchPlaceRequest) {
        case .success(let place):
            return place
        case .failure(let placesError):
            throw placesError
        }
    }
    
    func retrievePlacePhoto(for photo: GooglePlacesSwift.Photo) async throws -> UIImage {
        let fetchPhotoRequest =
          FetchPhotoRequest(photo: photo, maxSize: CGSizeMake(1200, 1200))
        switch await client.fetchPhoto(with: fetchPhotoRequest) {
        case .success(let uiImage):
          return uiImage
        case .failure(let placesError):
          throw placesError
        }

    }
}
