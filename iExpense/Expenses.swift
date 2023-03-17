//
//  Expense.swift
//  iExpense
//
//  Created by Ryan on 16/3/23.
//

import Foundation

class Expenses : ObservableObject {
    @Published var items = [ExpenseItem]()
}
