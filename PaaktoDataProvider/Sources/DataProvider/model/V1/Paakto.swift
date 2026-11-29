//
//  Paakto.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI
import SwiftData
import MapKit

public typealias Paakto = SchemaV1.Paakto

extension SchemaV1 {
    @Model
    public class Paakto {
        public var type: DateType
        public var date: Date
        public var place: Place
        public var note: String
        public var amount: String
        public var rating: RatingType
        
        public init(
            type: DateType,
            date: Date,
            place: Place,
            note: String,
            amount: String,
            rating: RatingType
        ) {
            self.type = type
            self.date = date
            self.place = place
            self.note = note
            self.amount = amount
            self.rating = rating
        }
        
        // MARK: Computed
        
        public var formattedDate: String {
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            return formatter.string(from: date)
        }
        
        public static var dummy: Paakto {
            return Paakto(type: .restaurant,
                          date: Date(),
                          place: Place.dummy,
                          note: "Sample note for the event",
                          amount: "$50",
                          rating: .okok)
        }
        
        
    }
}
