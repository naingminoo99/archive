//
//  ContentView.swift
//  Instafilter
//
//  Created by Ryan on 2/4/23.
//
import CoreImage
import CoreImage.CIFilterBuiltins
import SwiftUI

struct ContentView: View {
    
    @State private var image : Image?
    @State private var inputImage : UIImage?
    @State private var intencity = 0.5
    @State private var currentFilter : CIFilter = CIFilter()
    @State private var showingPicker = false
    
    let context = CIContext()
    
    var body: some View {
        NavigationView {
            VStack {
                Spacer()
                ZStack {
                    Text("Select an Image first")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    image?
                        .resizable()
                        .scaledToFit()
                }
                Spacer()
                // Image Editing Stack
                Group{
                    VStack {
                        Text("Filter Intensity : \(intencity, specifier: "%.1f")")
                            .font(.caption2)
                        Slider(value: $intencity, in: 0...1)
                            .onChange(of: intencity, perform: {_ in applyFilter()})
                        
                        Button("Change filter", action: applyFilter)
                    }
                    .padding()
                }
                .background(.ultraThinMaterial)
                .opacity(image == nil ? 0 : 1)
                // End Of Edit Option Stack
            }
            .navigationTitle("Instafilter")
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
        
        let beginImg = CIImage(image: inputImage)
        currentFilter.setValue(beginImg, forKey: kCIInputImageKey)
        applyFilter()
    }
    
    func saveImage() {
        guard let inputImage = inputImage else {return}
        let imageSaver = ImageSaver()
        imageSaver.saveImage(image: inputImage)
    }
    
    func applyFilter() {
        currentFilter.setValue(Float(intencity), forKey: kCIInputIntensityKey)
        guard let outputImage = currentFilter.outputImage else { return }
        if let cgImg = context.createCGImage(outputImage, from: outputImage.extent) {
            let uiImg = UIImage(cgImage: cgImg)
            
            image = Image(uiImage: uiImg)
        }
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
