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
    
    let descriptions = [
        "Accommodation": "This resort offers a variety of on-site accommodations to suit different preferences and budgets.",
        "Beginners": "This resort is ideal for beginners with a wide range of ski schools and beginner-friendly slopes.",
        "Cross-country": "This resort has an extensive network of cross-country ski routes with breathtaking views of the surrounding nature.",
        "Eco-friendly": "This resort is committed to sustainability and has received recognition for its environmentally friendly practices.",
        "Family": "This resort is perfect for families with activities and amenities that cater to both kids and adults."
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
    
    var description: String {
        if let message = descriptions[name] {
            return message
        } else {
            fatalError("Unknown facility type: \(name)")
        }
    }

}
