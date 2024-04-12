//
//  DateType.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import Foundation

enum DateType: CaseIterable, Codable {
    case casual, movie, restaurant, foodCourt, activity
    
    var label: String {
        switch self {
        case .casual:
            return "Casual"
        case .movie:
            return "Movie"
        case .restaurant:
            return "Restaurant"
        case .foodCourt:
            return "Food Court"
        case .activity:
            return "Activity"
        }
    }
}
