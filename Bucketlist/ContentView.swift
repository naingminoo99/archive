//
//  ContentView.swift
//  Bucketlist
//
//  Created by Ryan on 4/4/23.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        Text("Hello, world!")
        .padding()
        .onTapGesture {
            let str = "Test Message"
            let url = getDocumentsDirectory().appendingPathComponent("message.txt")
            do {
                
            }

        }
    }
    
    func getDocumentsDirectory() -> URL {
        // find all possible documents directories for this user
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)

        // just send back the first one, which ought to be the only one
        return paths[0]
    }

}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
