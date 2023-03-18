//
//  Mission.swift
//  MoonShot
//
//  Created by Ryan on 18/3/23.
//

import Foundation

struct Mission : Codable,Identifiable {
    
    struct CrewRole : Codable {
        let name : String
        let roile : String
    }

    let id : Int
    let launchDate : String?
    let crew : [CrewRole]
    let description : String
}
