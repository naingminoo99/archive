//
//  Order.swift
//  CupcakeCorner
//
//  Created by Ryan on 28/3/23.
//

import SwiftUI

class Order : ObservableObject {
    static let types = ["Vanilla", "Strawberry", "Chocolate", "Rainbow"]
    
    @Published var type = 0
    @Published var quantity = 3
    
    @Published var specialRequestEnabled = false
    @Published var extraFrosting = false
    @Published var addSprinkle = false
}
