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
    var rating: Double
    
    init(
        type: DateType,
        date: Date,
        place: Place,
        note: String,
        amount: String,
        rating: Double
    ) {
        self.type = type
        self.date = date
        self.place = place
        self.note = note
        self.amount = amount
        self.rating = rating
    }
    
    // MARK: Computed
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    
    static var dummy: Paakto {
        return Paakto(type: .restaurant,
                      date: Date(),
                      place: Place.dummy,
                      note: "Sample note for the event",
                      amount: "$50",
                      rating: 4.0)
    }
    
    
}
