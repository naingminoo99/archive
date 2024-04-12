//
//  NewPakto.swift
//  Jalan Jalan
//
//  Created by Ryan on 11/4/24.
//

import SwiftUI

struct NewPaktoView: View {
    
    // MARK: Properties
    @Environment(Router.self) private var router
    
    @State private var selectedType: DateType = .casual
    @State private var selectedDate = Date()
    @State private var selectedPlace: Place?
    @State private var note = ""
    @State private var amount = ""
    @State private var rating = 5.0

    var body: some View {
//        Form {
//            
//            Section {
//                
//            } header: {
//                Text("Location")
//            }
//            
//            Section(header: Text("Type")) {
//                Picker("Type", selection: $selectedType) {
//                    ForEach(DateType.allCases, id: \.self) { type in
//                        Text(type.label).tag(type)
//                    }
//                }
//                .pickerStyle(MenuPickerStyle())
//            }
//
//            Section(header: Text("Date")) {
//                DatePicker("Date", selection: $selectedDate, displayedComponents: .date)
//                    .datePickerStyle(DefaultDatePickerStyle())
//            }
//
////            Section(header: Text("Place")) {
////                Picker("Place", selection: $selectedPlace) {
////                    ForEach(Place.allCases, id: \.self) { place in
////                        Text(place.rawValue.capitalized).tag(place)
////                    }
////                }
////                .pickerStyle(MenuPickerStyle())
////            }
//
//            Section(header: Text("Note")) {
//                TextField("Enter note", text: $note)
//            }
//
//            Section(header: Text("Amount")) {
//                TextField("Enter amount", text: $amount)
//                    .keyboardType(.numberPad)
//            }
//
//            Section(header: Text("Rating")) {
//                Stepper(value: $rating, in: 1...10, step: 0.5) {
//                    Text("Rating: \(rating)")
//                }
//            }
//
//            Section {
//                Button("Save") {
//                    // Create a new Paakto item with the entered data
////                    let newItem = Paakto(
////                        type: selectedType,
////                        date: selectedDate,
////                        place: Place(name: "", location: Coordinate2D),
////                        note: note,
////                        amount: amount,
////                        rating: rating
////                    )
//                    // Perform any additional actions with the new item (e.g., saving to a data store)
////                    print("New Paakto item created: \(newItem)")
//                    // Reset form fields if needed
//                }
//                .foregroundColor(.blue)
//            }
//        }
        SearchableMap()
        .navigationTitle("New Paakto")
    }
}

#Preview {
    NewPaktoView()
        .environment(Router.init())
}
