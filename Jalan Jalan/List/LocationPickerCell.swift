//
//  LocationPickerCell.swift
//  Jalan Jalan
//
//  Created by Ryan on 11/4/24.
//

import SwiftUI
import MapKit
import SwiftData

struct LocationPickerCell: View {
    
    @Environment(ThemeManager.self) private var theme
    
    var body: some View {
        VStack(spacing: 0) {
            LabeledContent("Pick a location", value: "Location")
                .padding()
            Map {
                
            }
        }
        .background()
        .clipShape(RoundedRectangle(cornerRadius: theme.cardViewCornerRadius, style: /*@START_MENU_TOKEN@*/.continuous/*@END_MENU_TOKEN@*/))
    }
}

#Preview {
    VStack {
        LocationPickerCell()
            .frame(height: 200)
            .padding()
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    .background(.gray)
    .environment(ThemeManager.shared)
}
