//
//  ExpenseItem.swift
//  iExpense
//
//  Created by Ryan on 16/3/23.
//

import Foundation

struct ExpenseItem : Identifiable, Codable {
    let id = UUID()
    let name : String
    let type : String
    let amount : Double
}
