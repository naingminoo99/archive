//
//  AddExpense.swift
//  iExpense
//
//  Created by Ryan on 16/3/23.
//

import SwiftUI

struct AddExpense: View {
    
    @State private var name = ""
    @State private var type = "personal"
    @State private var amount = 0.0
    
    let types = ["Business" ,  "Personal"]
    var body: some View {
        Form {
            TextField("Name", text: $name)
            
            Picker("Type", selection: $type) {
                ForEach(types, id: \.self) { type in
                    Text(type)
                }
            }
            
            TextField("Amount", value: $amount , format: .currency(code: "USD"))
        }
    }
}

struct AddExpense_Previews: PreviewProvider {
    static var previews: some View {
        AddExpense()
    }
}
