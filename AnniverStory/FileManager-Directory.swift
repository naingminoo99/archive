//
//  FileManager-Directory.swift
//  Bucketlist
//
//  Created by Ryan on 12/4/23.
//

import Foundation


extension FileManager {
    static var documentDirectory : URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0]
    }
}
