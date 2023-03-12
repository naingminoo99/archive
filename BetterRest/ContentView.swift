//
//  ContentView.swift
//  BetterRest
//
//  Created by Ryan on 12/3/23.
//

import CoreML
import SwiftUI

struct ContentView: View {
    
    @State var wakeUpTime = Date.now
    @State var amountOfSleep = 8.0
    @State var cupOfCoffee = 1
    
    @State var alertTitle = ""
    @State var alertMessage = ""
    @State var showAlert = false
    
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
            .alert(alertTitle, isPresented: $showAlert) {} message: {
                Text(alertMessage)
            }
        }
    }
    
    func calculateBedTime() {
        do{
            let config = MLModelConfiguration()
            let model = try SleepCalculator(configuration: config)
            
            let components = Calendar.current.dateComponents([.hour,.minute], from: wakeUpTime)
            let hour = components.hour ?? 0
            let minute = components.minute ?? 0
            
            let prediction = try model.prediction(wake: Double(hour+minute), estimatedSleep: amountOfSleep, coffee: Double(cupOfCoffee))
            let sleepTime = wakeUpTime - prediction.actualSleep
            
            alertTitle = "Your ideal bedtime is..."
            alertMessage = sleepTime.formatted(date: .omitted, time: .shortened)
        }
        catch{
            alertTitle = "Error"
            alertMessage =  "Something went wrong while preditcing your bedtime"
        }
        
        showAlert = true
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
