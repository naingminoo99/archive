//
//  Together.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import Foundation

class Together : ObservableObject,Codable {

    var startDate : Date
    var person1 : Person
    var person2 : Person
    
    private let savePath = FileManager.documentDirectory.appendingPathComponent("savedData")
    
    
    var isEmpty : Bool {
        return self.person1.name.count == 0
    }
    
    
    // - Data Load and Write
    init() {
        do {
            let data = try Data(contentsOf: savePath)
            let decoded = try JSONDecoder().decode(Together.self, from: data)
            self.startDate = decoded.startDate
            self.person1 = decoded.person1
            self.person2 = decoded.person2
        } catch {
            self.startDate = Date(timeIntervalSince1970: 0)
            self.person1 = Person(id: UUID(), name: "", nickName: "", dob: Date.now, gender: Gender.male)
            self.person2 = Person(id: UUID(), name: "", nickName: "", dob: Date.now, gender: Gender.female)
        }
    }
    
    func save() {
        do {
            let data = try JSONEncoder().encode(self)
            try data.write(to: savePath, options: [.atomicWrite, .completeFileProtection])
        } catch {
            print("Unable to save Data.")
        }
    }

}
