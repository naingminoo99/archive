//
//  WelcomeView.swift
//  SnowSeeker
//
//  Created by Ryan on 30/4/23.
//

import SwiftUI

struct WelcomeView: View {
    var body: some View {
        VStack {
            Text("Welcome to Snow Seeker")
                .font(.largeTitle)
            Text("Select a resort from the menu")
        }
    }
}

struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView()
    }
}
