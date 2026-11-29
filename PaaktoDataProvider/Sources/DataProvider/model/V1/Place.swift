//
//  Location.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftData
import SwiftUI

public typealias Place = SchemaV1.Place

extension SchemaV1 {
    @Model
    public class Place {
        public var name: String
        public var googlePlaceID: String?
        public var coordinate: Coordinate2D
        public var formattedAddress: String?
        
        @Relationship(deleteRule: .cascade, inverse: \Paakto.place) public var dates: [Paakto]?
        
        public init(
            name: String,
            googlePlaceID: String?,
            coordinate: Coordinate2D,
            formattedAddress: String?
        ) {
            self.name = name
            self.googlePlaceID = googlePlaceID
            self.coordinate = coordinate
            self.formattedAddress = formattedAddress
        }
        
        // MARK: Computed
        
        public static var dummy: Place {
            return Place(name: "Sample Place",
                         googlePlaceID: "ChIJN1t_tDeuEmsRUsoyG83frY4",
                         coordinate: Coordinate2D.dummy,
                         formattedAddress: "123 Sample St, Sample City, Country")
        }
        
        public var suggestedPlaceType: DateType {
            self.dates?.first?.type ?? .casual
        }
        
        public var pinImageName: String {
            suggestedPlaceType.imageName
        }

    }
}

