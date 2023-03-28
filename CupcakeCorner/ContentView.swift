//
//  ContentView.swift
//  CupcakeCorner
//
//  Created by Ryan on 28/3/23.
//

import SwiftUI


struct Response: Codable {
    var results: [Result]
}

struct Result: Codable {
    var trackId: Int
    var trackName: String
    var collectionName: String
}

struct ContentView: View {
    
    @StateObject var order = Order()
    
    var body: some View {
        VStack{
            
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
