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
    @Published private(set) var people : [Prospect]
    let saveKey = "SavedData"
    init() {
        if let data = UserDefaults.standard.data(forKey: saveKey) {
            if let decoded = try? JSONDecoder().decode([Prospect].self, from: data) {
                self.people = decoded
                return
            }
        }
        // NO Data
        self.people = []
    }
    
    private func save() {
        if let encoded = try? JSONEncoder().encode(people) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    func toggle(_ prospect : Prospect) {
        objectWillChange.send()
        prospect.isContacted.toggle()
        save()
    }
    
    func add( _ prospect : Prospect) {
        people.append(prospect)
        save()
    }
}
