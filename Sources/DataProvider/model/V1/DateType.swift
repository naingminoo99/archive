//
//  DateType.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI

public enum DateType: CaseIterable, Codable {
    case casual, movie, restaurant, foodCourt, activity
    
    public var label: String {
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
    
    public var tagView: some View {
        switch self {
        case .casual:
            return Label("Casual", systemImage: "person.fill")
        case .movie:
            return Label("Movie", systemImage: "film.fill")
        case .restaurant:
            return Label("Restaurant", systemImage: "fork.knife")
        case .foodCourt:
            return Label("Food Court", systemImage: "tray.fill")
        case .activity:
            return Label("Activity", systemImage: "sportscourt.fill")
        }
    }
}
