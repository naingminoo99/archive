//
//  ContentView.swift
//  SnowSeeker
//
//  Created by Ryan on 27/4/23.
//

import SwiftUI

extension View {
    
    @ViewBuilder func phoneOnlyView() -> some View {
        if UIDevice.current.userInterfaceIdiom == .phone {
            self.navigationViewStyle(.stack)
        } else {
            self
        }
    }
}

struct ContentView: View {

    let resorts : [Resort] = Bundle.main.decode("resorts.json")
    
    var body: some View {
        NavigationView {
            List(resorts) { resort in
                NavigationLink {
                    ResortView(resort: resort)
                } label: {
                    Image(resort.country)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 40, height: 20)
                        .clipShape(RoundedRectangle(cornerRadius: 5))
                        .overlay (
                            RoundedRectangle(cornerRadius: 5)
                                .stroke(lineWidth: 0.7)
                        )
                    VStack(alignment: .leading, content: {
                        Text(resort.name)
                            .font(.headline)
                        Text("\(resort.runs) runs")
                            .foregroundColor(.secondary)
                    })
                }
            }
            .navigationTitle("Resorts")
            
            WelcomeView()
        }
        .phoneOnlyView()
    }
    
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
