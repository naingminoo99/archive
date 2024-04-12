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
    var name: String
    var location: Coordinate2D
    @Relationship(deleteRule: .cascade, inverse: \Paakto.place) var dates: [Paakto]

    init(name: String, location: Coordinate2D, dates: [Paakto] = []) {
        self.name = name
        self.location = location
        self.dates = dates
    }
}
