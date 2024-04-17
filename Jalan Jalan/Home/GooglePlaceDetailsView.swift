//
//  GooglePlaceDetailsView.swift
//  Jalan Jalan
//
//  Created by Ryan on 15/4/24.
//

import SwiftUI

struct GooglePlaceDetailsView: View {
    
    let location: Location
    @Environment(\.dismiss) private var dismiss
    
    init(_ location: Location) {
        self.location = location
    }
    
    var body: some View {
        ScrollView(.vertical) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(alignment: .top, spacing: 10) {
                    
                    Text(location.name ?? "NA")
                        .font(.title)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .layoutPriority(1)
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.headline)
                    }
                    .buttonStyle(.bordered)
                    .clipShape(.circle)
                    .foregroundStyle(.secondary)
                }
                
                Text(location.formattedAddress ?? "NA")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                ScrollView(.horizontal) {
                    location.placeTypeIndicator
                    
                    Spacer()
                }
                
                GMSPlacePhotoWrapper(location)
                    .contentMargins(.horizontal, 15, for: .scrollContent)
                    .padding(.horizontal, -15.0)
                
                location.summaryView
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(15)
        }
    }
}

#Preview {
    GooglePlaceDetailsView(Location.dummy)
}
