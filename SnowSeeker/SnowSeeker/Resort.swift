//
//  Resort.swift
//  SnowSeeker
//
//  Created by Ryan on 27/4/23.
//

import Foundation


struct Resort : Codable,Identifiable {
    let id: String
    let name: String
    let country: String
    let description: String
    let imageCredit: String
    let price: Int
    let size: Int
    let snowDepth: Int
    let elevation: Int
    let runs: Int
    let facilities: [String]
    
    var facilityType : [Facility] {
        facilities.map(Facility.init)
    }
    
    var resortSize : String {
        switch size {
        case 2 :
            return "Medium"
        case 3 :
            return "Large"
        default:
            return "Small"
        }
    }
    
    var priceIndicator : String {
        String(repeating: "$", count: price)
    }
    
    
    static let allResorts: [Resort] = Bundle.main.decode("resort.json")
    static let example = allResorts[0]
}
