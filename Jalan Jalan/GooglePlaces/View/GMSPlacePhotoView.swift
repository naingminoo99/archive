//
//  GMSPlacePhotoView.swift
//  Jalan Jalan
//
//  Created by Ryan on 17/4/24.
//

import SwiftUI
import GooglePlacesSwift

public enum ViewState {
    case loading, loaded, error(any Error)
}

struct GMSPlacePhotoView: View {
    
    let metaData: GooglePlacesSwift.Photo
    @State private var image: UIImage?
    @State private var state: ViewState
    
    init(_ metaData: GooglePlacesSwift.Photo) {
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
    
    @MainActor func loadPhoto() {
        let gpm = GooglePlacesManager.shared
        Task {
            do {
                let uiImage = try await gpm.retrievePlacePhoto(for: metaData)
                DispatchQueue.main.async {
                    self.state = .loaded
                    self.image = uiImage
                }
            } catch(let error) {
                print(error.localizedDescription)
            }
        }
    }
    
}

//#Preview {
//    GMSPlacePhotoView()
//}
