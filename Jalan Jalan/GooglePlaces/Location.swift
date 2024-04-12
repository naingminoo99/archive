//
//  Location.swift
//  Jalan Jalan
//
//  Created by Ryan on 12/4/24.
//

import GooglePlaces
import CoreLocation
import UIKit

struct Location {
    let name: String?
    let placeID: String?
    let coordinate: CLLocationCoordinate2D
    let phoneNumber: String?
    let formattedAddress: String?
    let rating: Float
    let priceLevel: GMSPlacesPriceLevel
    let types: [String]?
    let website: URL?
    let attributions: NSAttributedString?
    let viewportInfo: GMSPlaceViewportInfo?
    let addressComponents: [GMSAddressComponent]?
    let plusCode: GMSPlusCode?
    let openingHours: GMSOpeningHours?
    let currentOpeningHours: GMSOpeningHours?
    let secondaryOpeningHours: [GMSOpeningHours]?
    let userRatingsTotal: UInt
    let photos: [GMSPlacePhotoMetadata]?
    let UTCOffsetMinutes: NSNumber?
    let businessStatus: GMSPlacesBusinessStatus
    let editorialSummary: String?
    let iconBackgroundColor: UIColor?
    let iconImageURL: URL?
    
    init(objcPlace: GMSPlace) {
        self.name = objcPlace.name
        self.placeID = objcPlace.placeID
        self.coordinate = objcPlace.coordinate
        self.phoneNumber = objcPlace.phoneNumber
        self.formattedAddress = objcPlace.formattedAddress
        self.rating = objcPlace.rating
        self.priceLevel = objcPlace.priceLevel
        self.types = objcPlace.types
        self.website = objcPlace.website
        self.attributions = objcPlace.attributions
        self.viewportInfo = objcPlace.viewportInfo
        self.addressComponents = objcPlace.addressComponents
        self.plusCode = objcPlace.plusCode
        self.openingHours = objcPlace.openingHours
        self.currentOpeningHours = objcPlace.currentOpeningHours
        self.secondaryOpeningHours = objcPlace.secondaryOpeningHours
        self.userRatingsTotal = objcPlace.userRatingsTotal
        self.photos = objcPlace.photos
        self.UTCOffsetMinutes = objcPlace.utcOffsetMinutes
        self.businessStatus = objcPlace.businessStatus
        self.editorialSummary = objcPlace.editorialSummary
        self.iconBackgroundColor = objcPlace.iconBackgroundColor
        self.iconImageURL = objcPlace.iconImageURL
    }

}

extension Location: Identifiable, Hashable {
    // Conforming to Identifiable with a unique identifier
    var id: String {
        self.placeID ?? UUID().uuidString
    }

    // Implementing Hashable by providing a custom hashValue
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    // Implementing Equatable to compare two Location instances
    static func == (lhs: Location, rhs: Location) -> Bool {
        return lhs.id == rhs.id
    }

    // Implementing Codable to support encoding and decoding
    enum CodingKeys: String, CodingKey {
        case name, placeID, coordinate, phoneNumber, formattedAddress
        case rating, priceLevel, types, website, attributions, viewportInfo
        case addressComponents, plusCode, openingHours, currentOpeningHours
        case secondaryOpeningHours, userRatingsTotal, photos, UTCOffsetMinutes
        case businessStatus, editorialSummary, iconBackgroundColor, iconImageURL
    }
}
