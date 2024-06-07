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
    
    public var ratingValue: Double {
        switch self {
        case .meh: return 1.0
        case .aight: return 2.0
        case .okok: return 3.0
        case .damn: return 4.0
        case .hotDamn: return 5.0
        }
    }
    
    public static func from(value: Double) -> RatingType {
        switch value {
        case ..<1.5: return .meh
        case ..<2.5: return .aight
        case ..<3.5: return .okok
        case ..<4.5: return .damn
        default: return .hotDamn
        }
    }


}
