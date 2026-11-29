//
//  MeView.swift
//  HotProspect
//
//  Created by Ryan on 16/4/23.
//

import CoreImage
import CoreImage.CIFilterBuiltins
import SwiftUI

struct MeView: View {
    
    @State private var name = "Annoymus"
    @State private var emailAddress = "Unknown"
    @State private var qrCode = UIImage()
    
    let context = CIContext()
    let filter = CIFilter.qrCodeGenerator()
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Name", text: $name)
                        .textContentType(.name)
                    TextField("Email", text: $emailAddress)
                        .textContentType(.emailAddress)
                }
                
                Section {
                    HStack {
                        Image(uiImage: qrCode)
                            .resizable()
                            .interpolation(.none)
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                    .contextMenu {
                        Button {
                            ImageSaver().saveImage(image: qrCode)
                        } label: {
                            Label("Save to Photos", systemImage: "square.and.arrow.down")
                        }
                    }

                } footer: {
                    Text("Simply update the name and email adddress to generate the new QR Code.")
                }
            }
            .navigationTitle("My Info")
            .onAppear(perform: updateQRCode)
            .onChange(of: name) {_ in updateQRCode()}
            .onChange(of: emailAddress) {_ in updateQRCode()}
        }
    }
    
    func updateQRCode() {
        qrCode = generateQrCode(string: "\(name)\n\(emailAddress)")
    }
    
    func generateQrCode(string : String) -> UIImage {
        filter.message = Data(string.utf8)
        if let outputImage = filter.outputImage {
            if let cgImg = context.createCGImage(outputImage, from: outputImage.extent) {
                return UIImage(cgImage: cgImg)
            }
        }
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
}

struct MeView_Previews: PreviewProvider {
    static var previews: some View {
        MeView()
    }
}
