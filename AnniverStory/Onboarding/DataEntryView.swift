//
//  DataEntryView.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import SwiftUI

struct DataEntryView: View {
    
    @State private var name1 = ""
    @State private var nickname1 = ""
    
    @State private var name2 = ""
    @State private var nickname2 = ""
    
    @State private var startDate = Date.now
    
    
    var body: some View {
        Form {
            Section("Person 1") {
                TextField("Name", text: $name1)
                TextField("Nickname", text: $nickname1)
            }
            
            Section("Person 2") {
                TextField("Name", text: $name2)
                TextField("Nickname", text: $nickname2)
            }
            
            Section("Date") {
                DatePicker("Start Date", selection: $startDate)
            }
            
            Section {
                Button("Save") {
                    save()
                }
                .frame(maxWidth: .infinity, alignment: .center)
            }
        }
        .navigationTitle("Anniverstory")
    }
    
    func save() {
        
    }
}

struct DataEntryView_Previews: PreviewProvider {
    static var previews: some View {
        DataEntryView()
    }
}
