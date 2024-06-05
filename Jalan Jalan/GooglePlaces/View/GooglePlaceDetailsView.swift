//
//  GooglePlaceDetailsView.swift
//  Jalan Jalan
//
//  Created by Ryan on 15/4/24.
//

import SwiftUI
import GooglePlacesSwift

struct GooglePlaceDetailsView: View {
    
    let place: GooglePlaceModel
    @Environment(\.dismiss) private var dismiss
    @Environment(Router.self) private var router

    init(_ place: GooglePlaceModel) {
        self.place = place
    }
    
    var body: some View {
        ScrollView(.vertical) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(alignment: .top, spacing: 10) {
                    Text(place.displayName ?? "NA")
                        .font(.title2)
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
                
                Text(place.formattedAddress ?? "NA")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                ScrollView(.horizontal) {
                    place.placeTypeIndicator
                    
                    Spacer()
                }
                
                HStack {
                    
                    Button {
                        self.dismiss()
                        router.navigate(to: Routes.addNew(self.place))
                    } label: {
                        HorizontalLabel(title: "Create", systemImage: "folder.fill.badge.plus")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                }
                
                place.summaryView

                GMSPlacePhotoWrapper(place)
                    .contentMargins(.horizontal, 15, for: .scrollContent)
                    .padding(.horizontal, -15.0)
                
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(15)
        }
    }
}

#Preview {
    GooglePlaceDetailsView(GooglePlaceModel.dummy)
}
