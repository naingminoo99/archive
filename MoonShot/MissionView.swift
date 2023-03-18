//
//  MissionView.swift
//  MoonShot
//
//  Created by Ryan on 18/3/23.
//

import SwiftUI

struct MissionView: View {
    
    struct CrewMember {
        let astronaut : Astronaut
        let role : String
    }
    
    let mission : Mission
    let crew : [CrewMember]
    
    var body: some View {
        GeometryReader { geo in
            ScrollView {
                // Image
                VStack {
                    Image(mission.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: geo.size.width * 0.6)
                        .padding(.top)
                    
                    VStack(alignment: .leading, content: {
                        Text("Mission Hightlighs")
                            .font(.title.bold())
                        Text(mission.description)
                    })
                    .padding()
                }
                
            }
            .navigationTitle(mission.displayName)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    init(mission: Mission, astronauts: [String : Astronaut]) {
        self.mission = mission
        
        self.crew = mission.crew.map({ member in
            if let astronaut = astronauts[member.name]{
                return CrewMember(astronaut: astronaut, role: member.role)
            }
            else{
                fatalError("Cannot find \(member.name)")
            }
        })
    }
}

struct MissionView_Previews: PreviewProvider {
    static var astronauts : [String : Astronaut] = Bundle.main.decode("astronauts.json")
    static var missions : [Mission] = Bundle.main.decode("missions.json")
    
    static var previews: some View {
        MissionView(mission: missions[0], astronauts: astronauts)
            .preferredColorScheme(.dark)
    }
}
