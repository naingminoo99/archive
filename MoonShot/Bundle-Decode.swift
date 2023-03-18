//
//  Bundle-Decode.swift
//  MoonShot
//
//  Created by Ryan on 18/3/23.
//

import Foundation


extension Bundle {
    func decode<T:Codable>(_ file:String) -> T {
        guard let file = self.url(forResource: file, withExtension: nil) else {
            fatalError("Failed to locate the \(file).")
        }
        
        guard let data = try? Data(contentsOf: file) else {
            fatalError("Failed to load the \(file)")
        }
        
        guard let loaded = try? JSONDecoder().decode(T.self, from: data) else {
            fatalError("Failed to decode the \(file)")
        }
        
        return loaded
    }
}
