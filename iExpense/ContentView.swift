//
//  ContentView.swift
//  iExpense
//
//  Created by Ryan on 16/3/23.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var expenses = Expenses()
    
    var body: some View {
        NavigationView {
            List {
                ForEach(expenses.items , id: \.name){ item in
                    Text(item.name)
                }
                .onDelete(perform: removeItems)
            }
            .navigationTitle("iExpense")
            .toolbar {
                Button {
                    let item = ExpensItem(name: "Test", type: "Personal", amount: 5.0)
                    expenses.items.insert(item, at: 0)
                } label: {
                    Image(systemName: "plus")
                }
            }
            
        }
    }
    
    func removeItems (at offsets : IndexSet) {
        expenses.items.remove(atOffsets: offsets)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
