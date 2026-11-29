//
//  WelcomeView.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import SwiftUI

struct WelcomeView: View {
    var body: some View {
        NavigationView {
            VStack {
                Image("logo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .padding(.top, 50)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
                Text("Welcome to Anniverstory")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.top, 30)
                
                Text("Celebrate and cherish your special moments with our anniversary app. Keep track of important dates, create memories, and make your anniversary truly memorable.")
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 20)
                
                Spacer()
                
                
                NavigationLink {
                    DataEntryView()
                } label: {
                    Label("Get Started", systemImage: "arrow.right")

                }
                .padding()

            }
            .padding()
        }
    }
}

struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView()
    }
}
