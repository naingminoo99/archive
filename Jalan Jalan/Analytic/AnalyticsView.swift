//
//  AnalyticsView.swift
//  Jalan Jalan
//
//  Created by Ryan on 6/6/24.
//

import SwiftUI

struct AnalyticsView: View {
    
    @State private var date: Date = .now
    @State private var showMonthPicker = false
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Button {
                        showMonthPicker.toggle()
                    } label: {
                        HStack {
                            Text(date.yearAndMonthName())
                                .fontWeight(.semibold)
                            Image(systemName: "chevron.down.circle.fill")
                                .font(.footnote)
                                .fontWeight(.semibold)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .sheet(isPresented: $showMonthPicker) {
                MonthPicker(selectedDate: $date)
                    .interactiveDismissDisabled()
                    .presentationDetents([.fraction(0.3)])
                    .presentationBackgroundInteraction(
                        .disabled
                    )
                    .presentationBackground(.regularMaterial)
                    .presentationCornerRadius(15)
            }
    }
}

#Preview {
    NavigationStack {
        AnalyticsView()
    }
}
