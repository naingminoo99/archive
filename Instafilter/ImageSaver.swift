//
//  ImageSaver.swift
//  Instafilter
//
//  Created by Ryan on 2/4/23.
//

import Foundation
import SwiftUI

class ImageSaver : NSObject {
    
    func saveImage(image : UIImage){
        UIImageWriteToSavedPhotosAlbum(image, self, #selector(saveCompleted), nil)
    }

    @objc func saveCompleted(_ image : UIImage, didFinishSavingWithError error : Error? ,contextInfo : UnsafeRawPointer ) {
        print("Saved")
    }
}
