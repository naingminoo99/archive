//
//  ContentView.swift
//  Instafilter
//
//  Created by Ryan on 2/4/23.
//

import SwiftUI

struct ContentView: View {
    
    @State private var image : Image?
    @State private var inputImage : UIImage?
    @State private var showingPicker = false
    
    var body: some View {
        NavigationView {
            VStack {
                image?
                    .resizable()
                    .scaledToFit()
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {showingPicker = true}) {
                        Label("Select Image", systemImage: "plus")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        guard let inputImage = inputImage else {return}
                        let imageSaver = ImageSaver()
                        imageSaver.saveImage(image: inputImage)
                    }) {
                        Label("Save", systemImage: "square.and.arrow.down")
                    }
                    
                }
            }
            .sheet(isPresented: $showingPicker) {
                ImagePicker(image: $inputImage)
            }
            .onChange(of: inputImage){ _ in loadImage() }
        }
    }
    
    func loadImage() {
        guard let inputImage = inputImage else {return}
        image = Image(uiImage: inputImage)
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
