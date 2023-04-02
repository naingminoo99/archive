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
                ZStack {
                    Text("Select an Image first")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    image?
                        .resizable()
                        .scaledToFit()
                }
                
                
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {showingPicker = true}) {
                        Label("Select Image", systemImage: "plus")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: saveImage) {Label("Save", systemImage: "square.and.arrow.down")}
                        .disabled(image == nil ? true : false)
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
    
    func saveImage() {
        guard let inputImage = inputImage else {return}
        let imageSaver = ImageSaver()
        imageSaver.saveImage(image: inputImage)
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
