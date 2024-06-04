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
    
    private var imageName: String {
        switch self {
        case .casual:
            return "casual"
        case .movie:
            return "movie"
        case .restaurant:
            return "restaurant"
        case .foodCourt:
            return "foodCourt"
        case .activity:
            return "activity"
        }
    }
    
    public var tagView: some View {
        Image(imageName)
            .renderingMode(.template)
            .foregroundStyle(self.foregroundColor)
    }

    public var foregroundColor: Color {
        switch self {
        case .casual:
            return Color(red: 255/255, green: 192/255, blue: 203/255) // Darker Pink
        case .movie:
            return Color(red: 135/255, green: 206/255, blue: 235/255) // Darker Blue
        case .restaurant:
            return Color(red: 152/255, green: 251/255, blue: 152/255) // Darker Green
        case .foodCourt:
            return Color(red: 255/255, green: 239/255, blue: 160/255) // Darker Yellow
        case .activity:
            return Color(red: 255/255, green: 182/255, blue: 193/255) // Darker Coral
        }
    }
    
    public var backgroundColor: Color {
        switch self {
        case .casual:
            return Color(red: 255/255, green: 228/255, blue: 225/255) // Subtle Pastel Pink
        case .movie:
            return Color(red: 230/255, green: 247/255, blue: 255/255) // Subtle Pastel Blue
        case .restaurant:
            return Color(red: 234/255, green: 255/255, blue: 234/255) // Subtle Pastel Green
        case .foodCourt:
            return Color(red: 255/255, green: 250/255, blue: 210/255) // Subtle Pastel Yellow
        case .activity:
            return Color(red: 255/255, green: 182/255, blue: 193/255) // Subtle Pastel Coral
        }
    }

}
