//
//  Person.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import Foundation

enum Gender : String, Codable{
    case male
    case female
}


struct Person : Identifiable, Codable {
    var id = UUID()
    let name : String
    let nickName : String
    let dob : Date
    let gender : Gender
    
    init(id: UUID = UUID(), name: String, nickName: String, dob: Date, gender: Gender) {
        self.id = id
        self.name = name
        self.nickName = nickName
        self.dob = dob
        self.gender = gender
    }
}
