//
//  ContentView.swift
//  Instafilter
//
//  Created by Ryan on 2/4/23.
//

import SwiftUI

struct ContentView: View {
    
    @State private var image : Image?
    
    var body: some View {
        VStack {
            image?
                .resizable()
                .scaledToFit()
        }
        .onAppear(perform: loadImage)
    }
    
    func loadImage() {
        guard let initialImage = UIImage(named: "example") else {return}
        let beginImage = CIImage(image: initialImage)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
