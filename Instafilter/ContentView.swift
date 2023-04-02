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
    @State private var processedImage : UIImage?
    @State private var intencity = 0.5
    @State private var currentFilter : CIFilter = CIFilter.sepiaTone()
    @State private var showingPicker = false
    
    let context = CIContext()
        
    // End Filter Array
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
                        
                        ScrollView(.horizontal){
                            HStack(spacing : 10){
                                Button("Crystallize") { setFilter(CIFilter.crystallize()) }
                                    .padding()
                                    .background(Color.indigo)
                                    .foregroundColor(Color.black)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                
                                Button("Edges") { setFilter(CIFilter.edges()) }
                                    .padding()
                                    .background(Color.indigo)
                                    .foregroundColor(Color.black)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                
                                Button("Gaussian Blur") { setFilter(CIFilter.gaussianBlur()) }
                                    .padding()
                                    .background(Color.indigo)
                                    .foregroundColor(Color.black)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                
                                Button("Pixellate") { setFilter(CIFilter.pixellate()) }
                                    .padding()
                                    .background(Color.indigo)
                                    .foregroundColor(Color.black)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                
                                Button("Sepia Tone") { setFilter(CIFilter.sepiaTone()) }
                                    .padding()
                                    .background(Color.indigo)
                                    .foregroundColor(Color.black)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                
                                Button("Unsharp Mask") { setFilter(CIFilter.unsharpMask()) }
                                    .padding()
                                    .background(Color.indigo)
                                    .foregroundColor(Color.black)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                
                                Button("Vignette") { setFilter(CIFilter.vignette()) }
                                    .padding()
                                    .background(Color.indigo)
                                    .foregroundColor(Color.black)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                            }
                            .frame(height:100)
                            
                        }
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
    
    func setFilter(_ filter: CIFilter) {
        currentFilter = filter
        loadImage()
    }
    
    func loadImage() {
        guard let inputImage = inputImage else {return}
        
        let beginImg = CIImage(image: inputImage)
        currentFilter.setValue(beginImg, forKey: kCIInputImageKey)
        applyFilter()
    }
    
    func applyFilter() {
        let inputKeys = currentFilter.inputKeys
        
        if inputKeys.contains(kCIInputIntensityKey) { currentFilter.setValue(intencity, forKey: kCIInputIntensityKey) }
        if inputKeys.contains(kCIInputRadiusKey) { currentFilter.setValue(intencity * 200, forKey: kCIInputRadiusKey) }
        if inputKeys.contains(kCIInputScaleKey) { currentFilter.setValue(intencity * 10, forKey: kCIInputScaleKey) }
        
        guard let outputImage = currentFilter.outputImage else { return }
        if let cgImg = context.createCGImage(outputImage, from: outputImage.extent) {
            let uiImg = UIImage(cgImage: cgImg)
            image = Image(uiImage: uiImg)
            processedImage = uiImg
        }
    }
    
    func saveImage() {
        guard let processedImage = processedImage else {return}
        let imageSaver = ImageSaver()
        imageSaver.successHandler = {
            print("Success!")
        }

        imageSaver.errorHandler = {
            print("Oops: \($0.localizedDescription)")
        }
        imageSaver.saveImage(image: processedImage)
    }
    
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
