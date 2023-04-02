//
//  FilterButtonView.swift
//  Instafilter
//
//  Created by Ryan on 2/4/23.
//

import CoreImage
import CoreImage.CIFilterBuiltins
import SwiftUI

struct FilterButtonView: View {
    
    @Binding var filterBind : CIFilter
    @State var imageBase : UIImage?
    @State private var image : Image?
    
    var filter : CIFilter
    var filterName : String
    
    let context = CIContext()
    let intensity = 1.0
    
    var body: some View {
        VStack(spacing : 10) {
            image?
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 5.0))
            
            Text("\(filterName)")
                .font(.caption)
        }
        .onTapGesture {
            filterBind = filter
        }
        .frame(width: 100, height: 100)
        .onAppear(perform: applyFilter)
    }
    
    func applyFilter() {
        guard let imageBase = imageBase else {return}
        let beginImg = CIImage(image: imageBase)
        filter.setValue(beginImg, forKey: kCIInputImageKey)

        let inputKeys = filter.inputKeys

        if inputKeys.contains(kCIInputIntensityKey) { filter.setValue(intensity, forKey: kCIInputIntensityKey) }
        if inputKeys.contains(kCIInputRadiusKey) { filter.setValue(intensity * 200, forKey: kCIInputRadiusKey) }
        if inputKeys.contains(kCIInputScaleKey) { filter.setValue(intensity * 10, forKey: kCIInputScaleKey) }
        
        guard let outputImage = filter.outputImage else { return }
        if let cgImg = context.createCGImage(outputImage, from: outputImage.extent) {
            let uiImg = UIImage(cgImage: cgImg)
            image = Image(uiImage: uiImg)
        }
    }
}

