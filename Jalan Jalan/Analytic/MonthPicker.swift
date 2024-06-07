//
//  MonthPicker.swift
//  Jalan Jalan
//
//  Created by Ryan on 6/6/24.
//

import SwiftUI

struct MonthPicker: View {
    
    @Environment(\.dismiss) private var dismiss
    @Binding var selectedDate: Date
    
    let months: [String] = Calendar.current.shortMonthSymbols
    let columns = [
        GridItem(.adaptive(minimum: 80))
    ]
    
    var body: some View {
        NavigationStack {
            VStack {
                //year picker
                HStack {
                    Image(systemName: "chevron.left")
                        .frame(width: 24.0)
                        .onTapGesture {
                            var dateComponent = DateComponents()
                            dateComponent.year = -1
                            selectedDate = Calendar.current.date(byAdding: dateComponent, to: selectedDate)!
                            print(selectedDate)
                        }
                    
                    Text(String(selectedDate.year()))
                        .fontWeight(.bold)
                        .transition(.move(edge: .trailing))
                    
                    Image(systemName: "chevron.right")
                        .frame(width: 24.0)
                        .onTapGesture {
                            var dateComponent = DateComponents()
                            dateComponent.year = 1
                            selectedDate = Calendar.current.date(byAdding: dateComponent, to: selectedDate)!
                            print(selectedDate)
                        }
                }.padding(15)
                
                //month picker
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(months, id: \.self) { item in
                        Text(item)
                            .font(.headline)
                            .frame(width: 60, height: 33)
                            .bold()
                            .background(item == selectedDate.monthName() ?  Color.accentColor : Color.backgroundUniform)
                            .foregroundStyle(item == selectedDate.monthName() ?  Color.labelReversed : Color.text)
                            .cornerRadius(8)
                            .onTapGesture {
                                var dateComponent = DateComponents()
                                dateComponent.day = 1
                                dateComponent.month =  months.firstIndex(of: item)! + 1
                                dateComponent.year = Int(selectedDate.year())
                                print(item)
                                selectedDate = Calendar.current.date(from: dateComponent)!
                                print(selectedDate)
                            }
                    }
                }
                .padding(.horizontal)
            }
            .navigationTitle("Select a month")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Dismiss") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    MonthPicker(selectedDate: .constant(Date.now))
}


extension Date {
    func year() -> Int {
        return Calendar.current.component(.year, from: self)
    }
    
    func monthName() -> String {
        let month = Calendar.current.component(.month, from: self)
        return Calendar.current.shortMonthSymbols[month - 1]
    }
    
    func yearAndMonthName() -> String {
        let month = Calendar.current.component(.month, from: self)
        let year = Calendar.current.component(.year, from: self)
        return "\(Calendar.current.shortMonthSymbols[month - 1]) \(year)"
    }
    
    /// Returns the start date of the current month.
    var startOfMonth: Date? {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month], from: self)
        return calendar.date(from: components)
    }

    /// Returns the end date of the current month.
    var endOfMonth: Date? {
        let calendar = Calendar.current
        guard let startOfNextMonth = calendar.date(byAdding: .month, value: 1, to: self.startOfMonth ?? self) else {
            return nil
        }
        let endOfMonth = calendar.date(byAdding: .second, value: -1, to: startOfNextMonth)
        return endOfMonth
    }
    
    func isBetween(_ startDate: Date, and endDate: Date) -> Bool {
        return self >= startDate && self <= endDate
    }

}
