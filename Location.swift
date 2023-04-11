//
//  Location.swift
//  Bucketlist
//
//  Created by Ryan on 11/4/23.
//

import Foundation

struct Location : Codable, Identifiable, Equatable {
    let id : UUID
    var name : String
    var description : String
    let latitude : Double
    let longitude : Double
}
