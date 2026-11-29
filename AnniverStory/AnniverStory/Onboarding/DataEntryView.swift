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
    @State private var gender1 = Gender.male
    @State private var dob1 = Calendar.current.date(from: DateComponents(year: 1999, month: 1, day: 1)) ?? Date()

    @State private var name2 = ""
    @State private var nickname2 = ""
    @State private var gender2 = Gender.female
    @State private var dob2 = Calendar.current.date(from: DateComponents(year: 1999, month: 1, day: 1)) ?? Date()

    @State private var startDate = Date.now
    
    
    var body: some View {
        Form {
            Section("Person 1") {
                TextField("Name", text: $name1)
                TextField("Nickname", text: $nickname1)
                Picker("Gender", selection: $gender1) {
                    ForEach(Gender.allCases, id: \.self) { gender in
                        Text(gender.genderString()).tag(gender)
                    }
                }
                DatePicker("Birthday", selection: $dob1, displayedComponents: .date)
            }
            
            Section("Person 2") {
                TextField("Name", text: $name2)
                TextField("Nickname", text: $nickname2)
                Picker("Gender", selection: $gender1) {
                    ForEach(Gender.allCases, id: \.self) { gender in
                        Text(gender.genderString()).tag(gender)
                    }
                }
                DatePicker("Birthday", selection: $dob2, displayedComponents: .date)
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
        let person1 = Person(name: name1, nickName: nickname1, dob: dob1, gender: gender1)
        let person2 = Person(name: name2, nickName: nickname2, dob: dob2, gender: gender2)
        
        var data = Together()
        data.startDate = startDate
        data.person1 = person1
        data.person2 = person2
        
        data.save()
    }
}

struct DataEntryView_Previews: PreviewProvider {
    static var previews: some View {
        DataEntryView()
    }
}
