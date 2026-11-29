//
//  AstronautView.swift
//  MoonShot
//
//  Created by Ryan on 18/3/23.
//

import SwiftUI

struct AstronautView: View {
    
    let astronaut : Astronaut
    
    var body: some View {
        
        GeometryReader { geo in
            ScrollView {
                VStack(spacing: 10) {
                    Image(astronaut.id)
                        .resizable()
                        .scaledToFit()
                        .frame(width : geo.size.width * 1)
                    
                    VStack(alignment: .leading) {
                        Text(astronaut.description)
                    }
                    .padding()
                    
                }
            }
            .background(.darkBackground)
            .navigationTitle(astronaut.name)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct AstronautView_Previews: PreviewProvider {
    static var astronauts : [String : Astronaut] = Bundle.main.decode("astronauts.json")
    static var previews: some View {
        AstronautView(astronaut: astronauts["aldrin"] ?? Astronaut(id: "1", name: "aaaa", description: "AAAAA"))
            .preferredColorScheme(.dark)
    }
}
