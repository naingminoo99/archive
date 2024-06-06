//
//  File.swift
//  
//
//  Created by Ryan on 6/6/24.
//

import Swift

public enum RatingType: String, CaseIterable, Codable {
    case meh
    case aight
    case okok
    case damn
    case hotDamn
    
    public var title: String {
        switch self {
        case .meh:
            return "Meh"
        case .aight:
            return "Aight"
        case .okok:
            return "Ok Ok"
        case .damn:
            return "Damn"
        case .hotDamn:
            return "Hot Damn"
        }
    }
}
