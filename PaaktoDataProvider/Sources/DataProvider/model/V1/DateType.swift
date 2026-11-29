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
    
    public var imageName: String {
        switch self {
        case .casual:
//            return "casual"
            return "twoPerson"
        case .movie:
            return "movie"
        case .restaurant:
//            return "restaurant"
            return "chef"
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
    
    public var roundedTagView: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: 30, height: 30)
            .foregroundStyle(self.foregroundColor)
            .padding(10)
            .background(self.backgroundColor)
            .clipShape(.circle)
    }

    public var foregroundColor: Color {
        switch self {
        case .casual:
            return Color(red: 60/255, green: 179/255, blue: 113/255) // Darker Medium Sea Green
        case .movie:
            return Color(red: 100/255, green: 149/255, blue: 237/255) // Darker Cornflower Blue
        case .restaurant:
            return Color(red: 255/255, green: 105/255, blue: 180/255) // Darker Pink
        case .foodCourt:
            return Color(red: 255/255, green: 223/255, blue: 0/255)   // Darker Goldenrod
        case .activity:
            return Color(red: 255/255, green: 140/255, blue: 0/255)   // Darker Orange
        }
    }
    
    public var backgroundColor: Color {
        switch self {
        case .casual:
            return Color(red: 230/255, green: 248/255, blue: 230/255) // Subtle Pastel Medium Sea Green
        case .movie:
            return Color(red: 230/255, green: 247/255, blue: 255/255) // Subtle Pastel Cornflower Blue
        case .restaurant:
            return Color(red: 255/255, green: 200/255, blue: 220/255) // Subtle Pastel Pink
        case .foodCourt:
            return Color(red: 255/255, green: 250/255, blue: 205/255) // Subtle Pastel Goldenrod
        case .activity:
            return Color(red: 255/255, green: 210/255, blue: 150/255)   // Subtle Pastel Orange
        }
    }

}
