//
//  NavBarCustomDetent.swift
//  Jalan Jalan
//
//  Created by Ryan on 5/6/24.
//

import SwiftUI

struct DynamicDetentHeight: CustomPresentationDetent {
    static func height(in context: Context) -> CGFloat? {
        let portraitNavigationBarHeight: CGFloat = 44
        let landscapeNavigationBarHeight: CGFloat = 32
        
        // Get the current device orientation
        let currentOrientation = UIDevice.current.orientation
        
        // Determine the height based on the device orientation
        let navigationBarHeight: CGFloat
        if currentOrientation.isLandscape {
            navigationBarHeight = landscapeNavigationBarHeight
        } else {
            navigationBarHeight = portraitNavigationBarHeight
        }
        
        return navigationBarHeight
    }
}

extension PresentationDetent {
    static let dynamicDetent = Self.custom(DynamicDetentHeight.self)
}

