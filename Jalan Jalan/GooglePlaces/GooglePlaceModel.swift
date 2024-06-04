//
//  Location.swift
//  Jalan Jalan
//
//  Created by Ryan on 12/4/24.
//

import GooglePlaces
import CoreLocation
import UIKit
import SwiftUI

struct GooglePlaceModel {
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
    
    // MARK: Computed
    
    var placeDescription: String? {
        if let desc = types?.first {
            return desc.replacingOccurrences(of: "_", with: " ").capitalized
        }
        return nil
    }
    
    var photoMetaDatas: [WrappedGMSPlacePhotoMetaData] {
        if let photos = photos {
            return photos.map { p in
                WrappedGMSPlacePhotoMetaData(metadata: p)
            }
        }
        return []
    }
    
    // MARK: Views
    
    @ViewBuilder
    var placeTypeIndicator: some View {
        VStack(spacing: 5) {
            LazyImageView(url: iconImageURL, width: 30, height: 30, placeholderName: "marker")
            
            if let desc = placeDescription {
                Text(desc)
                    .font(.caption)
            }
        }
    }
    
    @ViewBuilder
    var summaryView: some View {
        if let summary = editorialSummary {
            VStack(alignment: .leading, spacing: 5) {
                Label("Summary", systemImage: "text.word.spacing")
                    .font(.caption)
                    .fontWeight(.semibold)
                Text(summary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .multilineTextAlignment(.leading)
            }
            .padding()
            .background(.backgroundCard)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
            .foregroundStyle(.text)
            
        } else {
            EmptyView()
        }
    }
    
    
    // MARK: Innits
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
    
    private init() {
        self.name = "Sample Location"
        self.placeID = "abcd1234"
        self.coordinate = CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194) // San Francisco coordinates
        self.phoneNumber = "+1234567890"
        self.formattedAddress = "123 Main St, San Francisco, CA"
        self.rating = 4.5
        self.priceLevel = .free
        self.types = ["restaurant", "cafe"]
        self.website = URL(string: "https://www.example.com")
        self.attributions = NSAttributedString(string: "Attributions Placeholder")
        self.viewportInfo = nil
        self.addressComponents = nil
        self.plusCode = nil
        self.openingHours = nil
        self.currentOpeningHours = nil
        self.secondaryOpeningHours = nil
        self.userRatingsTotal = 100
        self.photos = nil
        self.UTCOffsetMinutes = nil
        self.businessStatus = .operational
        self.editorialSummary = "This is a sample location."
        self.iconBackgroundColor = UIColor.blue
        self.iconImageURL = URL(string: "https://www.example.com/image.png")
    }
    
    static var dummy: GooglePlaceModel {
        self.init()
    }
    
}

extension GooglePlaceModel: Identifiable, Hashable {
    // Conforming to Identifiable with a unique identifier
    var id: String {
        self.placeID ?? UUID().uuidString
    }
    
    // Implementing Hashable by providing a custom hashValue
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    // Implementing Equatable to compare two Location instances
    static func == (lhs: GooglePlaceModel, rhs: GooglePlaceModel) -> Bool {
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

struct WrappedGMSPlacePhotoMetaData: Identifiable {
    var id = UUID()
    var metadata: GMSPlacePhotoMetadata
}
