//
//  Paakto.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI
import SwiftData
import MapKit

@Model
class Paakto {
    var type: DateType
    var date: Date
    var place: Place
    var note: String
    var amount: String
    var rating: String
    
    init(
        type: DateType,
        date: Date,
        place: Place,
        note: String,
        amount: String,
        rating: String
    ) {
        self.type = type
        self.date = date
        self.place = place
        self.note = note
        self.amount = amount
        self.rating = rating
    }
    
    init() {
        self.type = .casual
        self.date = .now
        self.place = Place(name: "Test", location: Coordinate2D(latitude: 1.282302, longitude: 103.858528))
        self.note = "note"
        self.amount = "amount"
        self.rating = "rating"
    }

//    init() {
//        self.type = .casual
//        self.name = "Test"
//        self.price = "Test"
//        self.rating = "Test"
//        self.note = "Test"
//        self.coordinate = Coordinate2D(latitude: 1.282302, longitude: 103.858528)
//    }
}
