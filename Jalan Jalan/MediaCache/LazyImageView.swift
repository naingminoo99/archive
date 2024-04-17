//
//  LazyImageView.swift
//  empmgmt
//
//  Created by Ryan on 20/3/24.
//

import SwiftUI
import Kingfisher

struct LazyImageView: View {
    
    let url: URL?
    var width: CGFloat? = nil
    var height: CGFloat? = nil
    var contentMode: SwiftUI.ContentMode = .fill
    var placeholderName: String?
        
    init(url: URL?,
         width: CGFloat? = nil,
         height: CGFloat? = nil,
         contentMode: SwiftUI.ContentMode = .fill,
         placeholderName: String? = nil) {
        self.url = url
        self.width = width
        self.height = height
        self.contentMode = contentMode
        self.placeholderName = placeholderName
    }
    
    var body: some View {
        KFImage.url(url)
            .resizable()
            .placeholder { progress in
                ProgressView()
            }
            .onFailureImage(UIImage(named: placeholderName ?? "placeholder"))
            .fade(duration: 0.25)
            .onProgress { receivedSize, totalSize in  }
            .onSuccess { result in  }
            .onFailure { error in }
            .aspectRatio(contentMode: contentMode)
            .frame(width: width, height: height, alignment: .center)
            .clipped()
    }
    
}

#Preview {
    LazyImageView(url: URL(string: "https://picsum.photos/200/300"))
}
