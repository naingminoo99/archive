//
//  GMSPlacePhotoWrapper.swift
//  Jalan Jalan
//
//  Created by Ryan on 17/4/24.
//

import SwiftUI
import GooglePlaces

struct GMSPlacePhotoWrapper: View {
    
    let location: GooglePlaceModel
    
    init(_ location: GooglePlaceModel) {
        self.location = location
    }
    
    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 10) {
                ForEach(location.photoMetaDatas) { metadat in
                    GMSPlacePhotoView(metadat.metadata)
                        .frame(height: 200)
                }
            }
        }
        .scrollIndicators(.hidden, axes: .horizontal)
    }
}

#Preview {
    GMSPlacePhotoWrapper(GooglePlaceModel.dummy)
}
