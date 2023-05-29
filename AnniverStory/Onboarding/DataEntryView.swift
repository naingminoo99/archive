//
//  DataEntryView.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import SwiftUI

struct DataEntryView: View {
    
    @State private var name1 = ""
    @State private var name2 = ""
    
    @State private var startDate = Date.now

        
    var body: some View {
        NavigationView {
            Form {
                Section("Person 1") {
                    
                }
                
                Section("Person 2") {
                    
                }
                
                Section("Date") {
                    
                }


            }
            .navigationTitle("Anniverstory")
        }
    }
}

struct DataEntryView_Previews: PreviewProvider {
    static var previews: some View {
        DataEntryView()
    }
}
