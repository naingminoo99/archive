//
//  ViewState.swift
//  Jalan Jalan
//
//  Created by Ryan on 7/6/24.
//

import Foundation

public enum ViewState {
    case loading, loaded, error(any Error)
}
