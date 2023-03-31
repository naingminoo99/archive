//
//  DataController.swift
//  BookWorm
//
//  Created by Ryan on 29/3/23.
//

import CoreData
import Foundation

class DataController : ObservableObject {
    let container = NSPersistentContainer(name: "CoreDataProject")
    
    init() {
        container.loadPersistentStores { description, error in
            if let error = error {
                print("Coire Data failed to load \(error.localizedDescription)")
            }
        }
    }
}
