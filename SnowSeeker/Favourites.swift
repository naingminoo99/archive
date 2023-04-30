//
//  Favourites.swift
//  SnowSeeker
//
//  Created by Ryan on 30/4/23.
//

import Foundation


class Favourites : ObservableObject {
    
    private var resorts : Set<String>
    private let saveKey = "Favourites"
    
    
    init() {
        // init
        resorts = []
    }
    
    func contain(_ resort : Resort) -> Bool {
        resorts.contains(resort.id)
    }
    
    func add(_ resort : Resort) {
        objectWillChange.send()
        resorts.insert(resort.id)
    }
    
    func remove(_ resort : Resort) {
        objectWillChange.send()
        resorts.remove(resort.id)
    }

    func save () {
        
    }
}
