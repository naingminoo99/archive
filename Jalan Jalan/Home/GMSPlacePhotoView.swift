//
//  GMSPlacePhotoView.swift
//  Jalan Jalan
//
//  Created by Ryan on 17/4/24.
//

import SwiftUI
import GooglePlaces

struct GMSPlacePhotoView: View {
    
    let metaData: GMSPlacePhotoMetadata
    @State private var image: UIImage?
    
    init(_ metaData: GMSPlacePhotoMetadata) {
        self.metaData = metaData
    }
    
    var body: some View {
        if let image = image {
            Image(.placeholder)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 5.0))
                .shadow(radius: 1)
        } else {
//            EmptyView()
            Image(.placeholder)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 10.0))
                .shadow(radius: 1)
        }
    }
    
    func loadPhoto() {
        Task {
            
        }
    }

}

//#Preview {
//    GMSPlacePhotoView()
//}
