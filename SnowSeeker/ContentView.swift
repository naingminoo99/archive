//
//  ContentView.swift
//  SnowSeeker
//
//  Created by Ryan on 27/4/23.
//

import SwiftUI

struct ContentView: View {
    @State private var searchText = ""
    let allNames = ["Subh", "Vina", "Melvin", "Stefanie", "Avery", "Bryant", "Cameron", "Dylan", "Ethan", "Fiona", "Gabrielle", "Hayden", "Isabelle", "Jasmine", "Kylie", "Landon", "Mason", "Nora", "Olivia", "Parker", "Quinn", "Riley", "Samantha", "Tyler", "Uma", "Victoria", "Wesley", "Xander", "Yasmine", "Zane", "Adeline", "Brianna", "Caleb", "Daisy", "Eli", "Faith", "Gavin", "Hailey", "Isaac", "Jenna", "Kai", "Lila", "Maggie", "Nathan", "Owen", "Penelope", "Quincy", "Raven", "Sophie", "Tanner", "Ulysses", "Valerie", "William", "Xiomara", "Yara", "Zachary", "Amelia", "Brendan", "Caroline", "Dominic", "Emerson", "Finn", "Gemma", "Haley", "Isaiah", "Jade", "Kieran", "Liam", "Madison", "Natalie", "Oscar", "Paige", "Quentin", "Rachel", "Savannah", "Trevor", "Uriah", "Violet", "Wyatt", "Xavier", "Yvette", "Zara", "Aiden", "Brooklyn", "Carter", "Delilah", "Evelyn", "Frankie", "Grace", "Henry", "Isabella", "Julian", "Katherine", "Liliana", "Miles", "Nina", "Oliver", "Peyton", "Quincy", "Ryder", "Scarlett", "Tristan", "Una", "Vivienne", "Wynter", "Xandra", "Yolanda", "Zora"]

    var body: some View {
        NavigationView {
            List(filteredList, id: \.self) { name in
                Text(name)
            }
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Look for something")
            .navigationTitle("Searching")
        }
    }
    
    var filteredList : [String] {
        if searchText.isEmpty {
            return allNames
        }
        else {
            return allNames.filter {$0.localizedCaseInsensitiveContains(searchText)}
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
