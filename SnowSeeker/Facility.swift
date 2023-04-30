//
//  Facility.swift
//  SnowSeeker
//
//  Created by Ryan on 30/4/23.
//

import Foundation
import SwiftUI

struct Facility : Identifiable {
    let id = UUID()
    var name : String
    
    private let icons = [
        "Accommodation": "house",
        "Beginners": "1.circle",
        "Cross-country": "map",
        "Eco-friendly": "leaf.arrow.circlepath",
        "Family": "person.3"
    ]
    
    var icon : some View {
        if let iconName = icons[name] {
            return Image(systemName: iconName)
                .foregroundColor(.secondary)
                .accessibilityLabel(name)
        } else {
            fatalError("incoprrect icon name")
        }
    }
}
