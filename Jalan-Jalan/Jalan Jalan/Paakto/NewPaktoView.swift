//
//  NewPakto.swift
//  Jalan Jalan
//
//  Created by Ryan on 11/4/24.
//

import SwiftUI
import DataProvider

struct NewPaktoView: View {
    
    // MARK: Properties
    @Environment(Router.self) private var router
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var placeName: String = ""
    @State private var selectedType: DateType = .casual
    @State private var selectedDate = Date()
    @State private var selectedPlace: Place?
    @State private var note = ""
    @State private var amount = ""
    @State private var rating: RatingType = .okok
    
    let location: GooglePlaceModel
    init(_ location: GooglePlaceModel) {
        self.location = location
        self._placeName = State(initialValue: location.displayName ?? "")
    }
    
    var body: some View {
        Form {
            
            Section {
                GoogleLocationCell(location)
                TextField("Place Name", text: $placeName)
            } header: {
                Text("Place Details")
            } footer: {
                Text("Place name can be edited")
            }

            Section(header: Text("Type")) {
                Picker("Type", selection: $selectedType) {
                    ForEach(DateType.allCases, id: \.self) { type in
                        Text(type.label).tag(type)
                    }
                }
                .pickerStyle(MenuPickerStyle())
            }
            
            Section(header: Text("Date")) {
                DatePicker("Date", selection: $selectedDate, displayedComponents: .date)
                    .datePickerStyle(DefaultDatePickerStyle())
            }
            
            Section {
                TextField("Enter note", text: $note)
            } header: {
                Text("Note")
            } footer: {
                Text("Optional")
            }
            
            Section {
                TextField("Enter amount", text: $amount)
                    .keyboardType(.numberPad)
            } header: {
                Text("Amount")
            } footer: {
                Text("Optional")
            }
            
            Section {
                Picker("Rating", selection: $rating) {
                    ForEach(RatingType.allCases, id: \.self) { rating in
                        Text(rating.title)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                
            }header: {
                Text("Rating")
            }
            
            Section {
                Button("Save") {
                    createPaakto()
                }
                .foregroundColor(.blue)
            }
        }
        .navigationTitle("New Paakto")
    }
    
    // MARK: MEthods
    
    func createPaakto() {
        let place = Place(
            name: placeName,
            googlePlaceID: location.id,
            coordinate: Coordinate2D(location.location),
            formattedAddress: location.formattedAddress
        )
        modelContext.insert(place)
        
        let date = Paakto(
            type: selectedType,
            date: selectedDate,
            place: place,
            note: note,
            amount: amount,
            rating: rating
        )
        modelContext.insert(date)
        
        dismiss()
    }
}

#Preview {
    NewPaktoView(GooglePlaceModel.dummy)
        .environment(Router.init())
}
