//
//  ExpenseItem.swift
//  iExpense
//
//  Created by Ryan on 16/3/23.
//

import Foundation

struct ExpensItem : Identifiable{
    let id = UUID()
    let name : String
    let type : String
    let amount : Double
}
