//
//  Location.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftData
import SwiftUI

@Model
class Place {
    let name: String
    let googlePlaceID: String?
    let coordinate: Coordinate2D
    let formattedAddress: String?

    @Relationship(deleteRule: .cascade, inverse: \Paakto.place) var dates: [Paakto]?
    
    init(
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
}
