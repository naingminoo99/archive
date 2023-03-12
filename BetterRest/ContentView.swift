//
//  ContentView.swift
//  BetterRest
//
//  Created by Ryan on 12/3/23.
//

import SwiftUI

struct ContentView: View {
    
    @State var wakeUpTime = Date.now
    @State var amountOfSleep = 8.0
    @State var cupOfCoffee = 1
    
    var body: some View {
        NavigationView {
            Form {
                // Time
                Section {
                    DatePicker("When you want to wake up ", selection: $wakeUpTime, displayedComponents: .hourAndMinute)
                }
                
                // Desired Sleep
                Section {
                    Stepper("\(amountOfSleep.formatted()) hours", value: $amountOfSleep, in: 4...12, step: 0.25)
                } header: {
                    Text("Desired amount of sleep")
                }
                
                // Coffee
                Section {
                    Stepper((cupOfCoffee == 1) ? "1 cup" : "\(cupOfCoffee) cups" , value: $cupOfCoffee , in: 1...10, step: 1)
                } header: {
                    Text("Daily coffee intake")
                }
                
            }
            .navigationTitle("Better Rest")
            .toolbar {
                Button("Calculate", action: calculateBedTime)
            }
        }
    }
    
    func calculateBedTime() {
        
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
