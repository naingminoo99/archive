//
//  Location.swift
//  Jalan Jalan
//
//  Created by Ryan on 12/4/24.
//

import SwiftUI
import CoreLocation
import GooglePlacesSwift

struct GooglePlaceModel: Identifiable, Hashable {

    let displayName: String?
    let placeID: String?
    let location: CLLocationCoordinate2D
    let internationalPhoneNumber: String?
    let formattedAddress: String?
    let rating: Float?
    let reviews: [GooglePlacesSwift.Review]?
    let priceLevel: GooglePlacesSwift.PriceLevel
    let types: Set<GooglePlacesSwift.PlaceType>?
    let websiteURL: URL?
    let attributions: AttributedString?
    let legacyAttributions: NSAttributedString?
    let viewportInfo: GooglePlacesSwift.RectangularCoordinateRegion?
    let addressComponents: [GooglePlacesSwift.AddressComponent]?
    let plusCode: GooglePlacesSwift.PlusCode?
    let regularOpeningHours: GooglePlacesSwift.OpeningHours?
    let currentOpeningHours: GooglePlacesSwift.OpeningHours?
    let currentSecondaryOpeningHours: [GooglePlacesSwift.OpeningHours]?
    let numberOfUserRatings: Int
    let photos: [GooglePlacesSwift.Photo]?
    let timeZone: TimeZone?
    let businessStatus: GooglePlacesSwift.BusinessStatus
    let editorialSummary: String?
    let iconBackgroundColor: UIColor?
    let iconMaskURL: URL?
    let supportsTakeout: Bool?
    let supportsDelivery: Bool?
    let supportsDineIn: Bool?
    let supportsCurbsidePickup: Bool?
    let isReservable: Bool?
    let servesBreakfast: Bool?
    let servesLunch: Bool?
    let servesDinner: Bool?
    let servesBeer: Bool?
    let servesWine: Bool?
    let servesBrunch: Bool?
    let servesVegetarianFood: Bool?
    let accessibilityOptions: GooglePlacesSwift.AccessibilityOptions?

    // MARK: Computed
    var placeDescription: String? {
        if let types = types, let desc = types.first {
            return desc.rawValue.replacingOccurrences(of: "_", with: " ").capitalized
        }
        return nil
    }
    
    var photoMetaDatas: [WrappedGMSPlacePhotoMetaData] {
        if let photos = photos {
            return photos.map { WrappedGMSPlacePhotoMetaData(metadata: $0) }
        }
        return []
    }
    
    // MARK: Views
    @ViewBuilder
    var placeTypeIndicator: some View {
        VStack(spacing: 5) {
            LazyImageView(url: iconMaskURL, width: 30, height: 30, placeholderName: "marker")
            
            if let desc = placeDescription {
                Text(desc)
                    .font(.caption)
            }
        }
    }
    
    @ViewBuilder
    var staticPlaceTypeIndicator: some View {
        VStack(spacing: 5) {
            Image(systemName: self.sfSymbol)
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
    
    // MARK: Initializers
    init(from place: any GooglePlacesSwift.PlaceProtocol) {
        self.displayName = place.displayName
        self.placeID = place.placeID
        self.location = place.location
        self.internationalPhoneNumber = place.internationalPhoneNumber
        self.formattedAddress = place.formattedAddress
        self.rating = place.rating
        self.reviews = place.reviews
        self.priceLevel = place.priceLevel
        self.types = place.types
        self.websiteURL = place.websiteURL
        self.attributions = place.attributions
        self.legacyAttributions = place.legacyAttributions
        self.viewportInfo = place.viewportInfo
        self.addressComponents = place.addressComponents
        self.plusCode = place.plusCode
        self.regularOpeningHours = place.regularOpeningHours
        self.currentOpeningHours = place.currentOpeningHours
        self.currentSecondaryOpeningHours = place.currentSecondaryOpeningHours
        self.numberOfUserRatings = place.numberOfUserRatings
        self.photos = place.photos
        self.timeZone = place.timeZone
        self.businessStatus = place.businessStatus
        self.editorialSummary = place.editorialSummary
        self.iconBackgroundColor = place.iconBackgroundColor
        self.iconMaskURL = place.iconMaskURL
        self.supportsTakeout = place.supportsTakeout
        self.supportsDelivery = place.supportsDelivery
        self.supportsDineIn = place.supportsDineIn
        self.supportsCurbsidePickup = place.supportsCurbsidePickup
        self.isReservable = place.isReservable
        self.servesBreakfast = place.servesBreakfast
        self.servesLunch = place.servesLunch
        self.servesDinner = place.servesDinner
        self.servesBeer = place.servesBeer
        self.servesWine = place.servesWine
        self.servesBrunch = place.servesBrunch
        self.servesVegetarianFood = place.servesVegetarianFood
        self.accessibilityOptions = place.accessibilityOptions
    }

    private init() {
        self.displayName = "Sample Location"
        self.placeID = "abcd1234"
        self.location = CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194) // San Francisco coordinates
        self.internationalPhoneNumber = "+1234567890"
        self.formattedAddress = "123 Main St, San Francisco, CA"
        self.rating = 4.5
        self.priceLevel = .unspecified
        self.types = [.restaurant]
        self.websiteURL = URL(string: "https://www.example.com")
        self.attributions = nil
        self.legacyAttributions = NSAttributedString(string: "Attributions Placeholder")
        self.viewportInfo = nil
        self.addressComponents = nil
        self.plusCode = nil
        self.regularOpeningHours = nil
        self.currentOpeningHours = nil
        self.currentSecondaryOpeningHours = nil
        self.numberOfUserRatings = 100
        self.photos = nil
        self.timeZone = nil
        self.businessStatus = .operational
        self.editorialSummary = "This is a sample location."
        self.iconBackgroundColor = UIColor.blue
        self.iconMaskURL = URL(string: "https://www.example.com/image.png")
        self.supportsTakeout = nil
        self.supportsDelivery = nil
        self.supportsDineIn = nil
        self.supportsCurbsidePickup = nil
        self.isReservable = nil
        self.servesBreakfast = nil
        self.servesLunch = nil
        self.servesDinner = nil
        self.servesBeer = nil
        self.servesWine = nil
        self.servesBrunch = nil
        self.servesVegetarianFood = nil
        self.accessibilityOptions = nil
        self.reviews = nil // Initialize as nil or provide proper initialization
    }
    
    static var dummy: GooglePlaceModel {
        self.init()
    }
    
    private var sfSymbol: String {
        switch types?.first {
        case .accounting:
            return "dollarsign.circle"
        case .airport:
            return "airplane"
        case .amusementPark:
            return "ferriswheel"
        case .aquarium:
            return "tortoise"
        case .artGallery:
            return "paintpalette"
        case .atm:
            return "creditcard"
        case .bakery:
            return "birthday.cake"
        case .bank:
            return "building.columns"
        case .bar:
            return "wineglass"
        case .beautySalon:
            return "scissors"
        case .bicycleStore:
            return "bicycle"
        case .bookStore:
            return "book"
        case .bowlingAlley:
            return "figure.bowling"
        case .busStation:
            return "bus"
        case .cafe:
            return "cup.and.saucer"
        case .campground:
            return "tent"
        case .carDealer:
            return "car"
        case .carRental:
            return "car.2"
        case .carRepair:
            return "wrench"
        case .carWash:
            return "bubbles"
        case .casino:
            return "die.face.5"
        case .cemetery:
            return "cross"
        case .church:
            return "church"
        case .cityHall:
            return "building.2"
        case .clothingStore:
            return "tshirt"
        case .convenienceStore:
            return "cart"
        case .courthouse:
            return "building.columns"
        case .dentist:
            return "mouth"
        case .departmentStore:
            return "building"
        case .doctor:
            return "stethoscope"
        case .drugstore:
            return "pills"
        case .electrician:
            return "bolt"
        case .electronicsStore:
            return "tv"
        case .embassy:
            return "flag"
        case .fireStation:
            return "flame"
        case .florist:
            return "flower"
        case .funeralHome:
            return "coffin"
        case .furnitureStore:
            return "bed.double"
        case .gasStation:
            return "fuelpump"
        case .groceryOrSupermarket:
            return "cart.fill"
        case .gym:
            return "figure.walk"
        case .hairCare:
            return "comb"
        case .hardwareStore:
            return "hammer"
        case .hinduTemple:
            return "temple"
        case .homeGoodsStore:
            return "house"
        case .hospital:
            return "cross.case"
        case .insuranceAgency:
            return "shield"
        case .jewelryStore:
            return "diamond"
        case .laundry:
            return "washer"
        case .lawyer:
            return "scales"
        case .library:
            return "books.vertical"
        case .lightRailStation:
            return "tram"
        case .liquorStore:
            return "wine.bottle"
        case .localGovernmentOffice:
            return "building.2"
        case .locksmith:
            return "lock"
        case .lodging:
            return "bed.double"
        case .mealDelivery:
            return "takeoutbag.and.cup.and.straw"
        case .mealTakeaway:
            return "bag"
        case .mosque:
            return "mosque"
        case .movieRental:
            return "film"
        case .movieTheater:
            return "film.fill"
        case .movingCompany:
            return "truck"
        case .museum:
            return "paintbrush"
        case .neighborhood:
            return "house"
        case .nightClub:
            return "music.note"
        case .painter:
            return "paintbrush"
        case .park:
            return "leaf"
        case .parking:
            return "parkingsign"
        case .petStore:
            return "pawprint"
        case .pharmacy:
            return "pills"
        case .physiotherapist:
            return "figure.walk"
        case .plumber:
            return "wrench"
        case .police:
            return "shield"
        case .primarySchool:
            return "books.vertical"
        case .realEstateAgency:
            return "house"
        case .restaurant:
            return "fork.knife"
        case .roofingContractor:
            return "house"
        case .rvPark:
            return "car"
        case .school:
            return "books.vertical"
        case .secondarySchool:
            return "books.vertical"
        case .shoeStore:
            return "shoe"
        case .shoppingMall:
            return "bag"
        case .spa:
            return "leaf"
        case .stadium:
            return "sportscourt"
        case .storage:
            return "box"
        case .store:
            return "bag"
        case .subwayStation:
            return "tram"
        case .supermarket:
            return "cart.fill"
        case .synagogue:
            return "starofdavid"
        case .taxiStand:
            return "taxi"
        case .trainStation:
            return "train"
        case .transitStation:
            return "tram"
        case .travelAgency:
            return "airplane"
        case .touristAttraction:
            return "star"
        case .university:
            return "graduationcap"
        case .veterinaryCare:
            return "pawprint"
        case .zoo:
            return "pawprint"
        default:
            return "mappin.and.ellipse" // Default icon for any unhandled types
        }
    }

    
    // MARK: Conformance to Identifiable, Hashable, and Codable
    var id: String {
        self.placeID ?? UUID().uuidString
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func == (lhs: GooglePlaceModel, rhs: GooglePlaceModel) -> Bool {
        return lhs.id == rhs.id
    }

    enum CodingKeys: String, CodingKey {
        case displayName, placeID, location, internationalPhoneNumber, formattedAddress
        case rating, reviews, priceLevel, types, websiteURL, attributions, legacyAttributions
        case viewportInfo, addressComponents, plusCode, regularOpeningHours, currentOpeningHours
        case currentSecondaryOpeningHours, numberOfUserRatings, photos, timeZone, businessStatus
        case editorialSummary, iconBackgroundColor, iconMaskURL, supportsTakeout, supportsDelivery
        case supportsDineIn, supportsCurbsidePickup, isReservable, servesBreakfast, servesLunch
        case servesDinner, servesBeer, servesWine, servesBrunch, servesVegetarianFood, accessibilityOptions
    }
}

struct WrappedGMSPlacePhotoMetaData: Identifiable {
    var id = UUID()
    var metadata: GooglePlacesSwift.Photo
}
