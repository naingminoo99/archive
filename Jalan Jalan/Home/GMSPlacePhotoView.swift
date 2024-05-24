//
//  GMSPlacePhotoView.swift
//  Jalan Jalan
//
//  Created by Ryan on 17/4/24.
//

import SwiftUI
import GooglePlaces

public enum ViewState {
    case loading, loaded, error(any Error)
}

struct GMSPlacePhotoView: View {
    
    let metaData: GMSPlacePhotoMetadata
    @State private var image: UIImage?
    @State private var state: ViewState
    
    init(_ metaData: GMSPlacePhotoMetadata) {
        self.metaData = metaData
        self.state = .loading
    }
    
    var body: some View {
        ZStack {
            switch state {
            case .loading:
                ProgressView()
            case .loaded:
                Image(uiImage: image!)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 5.0))
                    .shadow(radius: 1)
            case .error(let error):
                ContentUnavailableView("Error", image: "exclamation.mark", description: Text(verbatim: error.localizedDescription))
            }
        }
        .onAppear {
            self.loadPhoto()
        }
    }
    
    func loadPhoto() {
        let client = GMSPlacesClient.shared()
        Task {
            client.loadPlacePhoto(metaData) { image, error in
                if let error = error {
                    DispatchQueue.main.async {
                        self.state = .error(error)
                    }
                } else {
                    DispatchQueue.main.async {
                        self.state = .loaded
                        self.image = image
                    }
                }
            }
        }
    }
    
}

//#Preview {
//    GMSPlacePhotoView()
//}
