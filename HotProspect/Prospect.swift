//
//  Prospect.swift
//  HotProspect
//
//  Created by Ryan on 16/4/23.
//

import SwiftUI

class Prospect : Identifiable, Codable {
    var id = UUID()
    var name = "Anonymous"
    var emailAddress = ""
    fileprivate (set) var isContacted = false
}

@MainActor class Prospects : ObservableObject {
    @Published var people : [Prospect]
    
    init() {
        if let data = UserDefaults.standard.data(forKey: "SavedData") {
            if let decoded = try? JSONDecoder().decode([Prospect].self, from: data) {
                self.people = decoded
                return
            }
        }
        // NO Data
        self.people = []
    }
    
    func save() {
        if let encoded = try? JSONEncoder().encode(people) {
            UserDefaults.standard.set(encoded, forKey: "SavedData")
        }
    }
    
    func toggle(_ prospect : Prospect) {
        objectWillChange.send()
        prospect.isContacted.toggle()
        save()
    }
}
