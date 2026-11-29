//
//  PersonView.swift
//  AnniverStory
//
//  Created by Ryan on 30/5/23.
//

import SwiftUI

struct PersonView: View {
    
    let person : Person
    
    var body: some View {
        VStack (alignment: .center, spacing: 10) {
            Image("person1")
                .resizable()
                .scaledToFill()
                .clipShape(Circle())
                .frame(width: 160, height: 160)
            
            HStack {
                VStack {
                    Text(person.name)
                        .font(.title)
                    Text(person.nickName)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            
        }
        .frame(width: 160)
    }
}

struct PersonView_Previews: PreviewProvider {
    static var previews: some View {
        PersonView(person: Person.example)
    }
}
