//
//  Router.swift
//  Jalan Jalan
//
//  Created by Ryan on 11/4/24.
//

import SwiftUI

enum Routes: Hashable {
    // Home
    case paaktoList,
         placeList,
         addNew(GooglePlaceModel),
         locationDetails(GooglePlaceModel),
         analytics
}

@Observable
class Router {
    
    var navPath = NavigationPath()
    
    public init() {}
    
    public func navigate(to destination: any Hashable) {
        navPath.append(destination)
    }
    
    public func navigateBack() {
        navPath.removeLast()
    }
    
    public func navigateToRoot() {
        navPath.removeLast(navPath.count)
    }
}

