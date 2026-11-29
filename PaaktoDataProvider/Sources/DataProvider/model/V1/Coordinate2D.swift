//
//  Coordinate2D.swift
//  Jalan Jalan
//
//  Created by Ryan on 2/4/24.
//

import SwiftUI
import MapKit

public struct Coordinate2D: Codable {
    let latitude: Double
    let longitude: Double
    
    init(latitude: Double, longitude: Double) {
        self.latitude = latitude
        self.longitude = longitude
    }
    
    static var dummy: Coordinate2D {
        Coordinate2D(latitude: 1.282302, longitude: 103.858528)
    }
    
    static var myRegion: MKCoordinateRegion {
        return .init(center: Coordinate2D.dummy.location, latitudinalMeters: 10000, longitudinalMeters: 10000)
    }
}

extension Coordinate2D {
    public init(_ location: CLLocationCoordinate2D) {
        self.latitude = location.latitude
        self.longitude = location.longitude
    }
    
    public var location: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
