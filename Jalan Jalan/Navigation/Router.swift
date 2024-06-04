//
//  Router.swift
//  Jalan Jalan
//
//  Created by Ryan on 11/4/24.
//

import SwiftUI

enum Routes: Hashable {
    // Home
    case list,
         addNew(GooglePlaceModel),
         locationDetails(GooglePlaceModel)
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

