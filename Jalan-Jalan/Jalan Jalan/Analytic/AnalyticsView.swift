//
//  AnalyticsView.swift
//  Jalan Jalan
//
//  Created by Ryan on 6/6/24.
//

import SwiftUI
import DataProvider
import SwiftData

struct AnalyticsView: View {
    
    @Environment(\.modelContext) var modelContext
    
    @State private var viewState: ViewState = .loading
    
    @State private var date: Date = .now
    @State private var showMonthPicker = false
    
    @State private var previousMonthDates: [Paakto] = []
    @State private var currentMonthDates: [Paakto] = []
    
    @State private var mostVisitedCategory: (type: DateType?, message: String)?
    @State private var mostSpentCategory: (type: DateType?, message: String)?
    @State private var averageRating: Double?
    @State private var highestRatedPlace: Place?
    
    
    var body: some View {
//        ScrollView(.vertical) {
//            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150, maximum: 400))], content: {
//                                
//                GroupBox {
//                    VStack(alignment: .center) {
//                        
//                        Image(currentMonthDates.mostVisitedType?.imageName ?? "")
//                            .resizable()
//                            .frame(width: 100, height: 100)
//                            .foregroundStyle(currentMonthDates.mostVisitedType?.foregroundColor ?? .accentColor)
//
//                        Text(currentMonthDates.mostVisitedType?.label ?? "Not Enough Data")
//                            .font(.title)
//                            .frame(maxWidth: .infinity, alignment: .center)
//                    }
//                } label: {
//                    Label("Most Visitied Category", systemImage: "dollarsign")
//                        .foregroundStyle(currentMonthDates.mostVisitedType?.foregroundColor ?? .accentColor)
//                }
//                .foregroundStyle(currentMonthDates.mostVisitedType?.foregroundColor ?? .accentColor)
//                .backgroundStyle(currentMonthDates.mostVisitedType?.backgroundColor ?? .backgroundCard)
//                .clipShape(RoundedRectangle(cornerRadius: 15))
//                
//                GroupBox {
//                    VStack(alignment: .center) {
//                        
//                        Image(currentMonthDates.mostSpentCategory?.imageName ?? "")
//                            .resizable()
//                            .frame(width: 100, height: 100)
//                            .foregroundStyle(currentMonthDates.mostSpentCategory?.foregroundColor ?? .accentColor)
//
//                        Text(currentMonthDates.mostSpentCategory?.label ?? "Not Enough Data")
//                            .font(.title)
//                            .frame(maxWidth: .infinity, alignment: .center)
//                    }
//                } label: {
//                    Label("Most Spended Category", systemImage: "dollarsign")
//                        .foregroundStyle(currentMonthDates.mostSpentCategory?.foregroundColor ?? .accentColor)
//                }
//                .foregroundStyle(currentMonthDates.mostSpentCategory?.foregroundColor ?? .accentColor)
//                .backgroundStyle(currentMonthDates.mostSpentCategory?.backgroundColor ?? .backgroundCard)
//                .clipShape(RoundedRectangle(cornerRadius: 15))
//                .shadow(radius: 1)
//                
//                GroupBox {
//                    VStack(alignment: .center) {
//                        
//                        Image("star")
//                            .resizable()
//                            .frame(width: 100, height: 100)
//                            .foregroundStyle(.accent)
//
//                        Text(String(currentMonthDates.averageRating))
//                            .font(.title)
//                            .frame(maxWidth: .infinity, alignment: .center)
//                    }
//                } label: {
//                    Label("Average rating", systemImage: "star")
//                        .foregroundStyle(.accent)
//                }
//                .foregroundStyle(.accent)
//                .backgroundStyle(.backgroundList)
//                .clipShape(RoundedRectangle(cornerRadius: 15))
//
//                
//                GroupBox {
//                    VStack(alignment: .center) {
//                        
//                        Image("star")
//                            .resizable()
//                            .frame(width: 100, height: 100)
//                            .foregroundStyle(.accent)
//
//                        Text(currentMonthDates.highestRatedPlace?.name ?? "Not Enough Data")
//                            .font(.title)
//                            .frame(maxWidth: .infinity, alignment: .center)
//                    }
//                } label: {
//                    Label("Highest Rated Place", systemImage: "map.fill")
//                        .foregroundStyle(.accent)
//                }
//                .foregroundStyle(.accent)
//                .backgroundStyle(.backgroundList)
//                .clipShape(RoundedRectangle(cornerRadius: 15))
//
//            })
//            .padding()
//        }
        
        List {
            // Most Visited Category Section
            Section {
                HStack {
                    mostVisitedCategory?.type?.roundedTagView
                    
                    VStack(alignment: .leading) {
                        Text(mostVisitedCategory?.type?.label ?? "Not Enough Data")
                            .font(.headline)
                        
                        Text("Total \(mostVisitedCategory?.message ?? "") times ")
                            .font(.callout)
                    }

                }
            } header: {
                Label("Most Visited Category", systemImage: "dollarsign")
            }
            
            // Most Spent Category Section
            Section {
                HStack {
                    mostSpentCategory?.type?.roundedTagView
                    
                    VStack(alignment: .leading) {
                        Text(mostSpentCategory?.type?.label ?? "Not Enough Data")
                            .font(.headline)
                        Text("Spent \(mostSpentCategory?.message ?? "")")
                            .font(.callout)
                    }

                }
            } header: {
                Label("Most Spent Category", systemImage: "dollarsign")
            }

            // Average Rating Section
            Section {
                HStack {
                    Image("star")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .foregroundStyle(.accent)
                        .padding(10)
                        .background(.backgroundList)
                        .clipShape(.circle)

                    Text(String(averageRating ?? 0))
                        .font(.headline)

                }
            } header: {
                Label("Average Rating", systemImage: "star")
            }
            
            // Highest Rated Place Section
            Section {
                HStack {
                    Image(systemName: "mappin")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .foregroundStyle(.accent)
                        .padding(10)
                        .background(.backgroundList)
                        .clipShape(.circle)
                    Text(highestRatedPlace?.name ?? "Not Enough Data")
                        .font(.headline)

                }
            } header: {
                Label("Highest Rated Place", systemImage: "map.fill")
            }
        }
//        .headerProminence(.increased)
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
        .onAppear {
            retrieveData()
        }
        .onChange(of: date) { oldValue, newValue in
            retrieveData()
        }
    }
    
    // MARK: Methods
    
    func retrieveData() {
        let start = date.startOfMonth!
        let end =  date.endOfMonth!
        
        let predicate = #Predicate<Paakto> { paakto in
            paakto.date >= start && paakto.date <= end
        }
        
        do {
            let fetchDescriptor = FetchDescriptor<Paakto>(predicate: predicate, sortBy: [SortDescriptor(\.date, order: .reverse)])
            currentMonthDates = try modelContext.fetch(fetchDescriptor)
            mostVisitedCategory = currentMonthDates.mostVisitedTypeInfo
            mostSpentCategory = currentMonthDates.mostSpentCategoryInfo
            averageRating = currentMonthDates.averageRating
            highestRatedPlace = currentMonthDates.highestRatedPlace
        } catch(let error) {
            viewState = .error(error)
        }
    }
}

#Preview {
    NavigationStack {
        AnalyticsView()
    }
}

// Extension for array of Paakto to add computed properties
extension Array where Element == Paakto {

    // Most visited type and its count
    var mostVisitedTypeInfo: (type: DateType?, message: String) {
        let counts = self.reduce(into: [DateType: Int]()) { counts, paakto in
            counts[paakto.type, default: 0] += 1
        }
        if let mostVisited = counts.max(by: { $0.value < $1.value }) {
            return (mostVisited.key, mostVisited.value.formatted())
        }
        return (nil, "")
    }

    // Most spent category and its total amount
    var mostSpentCategoryInfo: (type: DateType?, message: String) {
        let amountFormatter = NumberFormatter()
        amountFormatter.numberStyle = .decimal

        let amounts = self.reduce(into: [DateType: Double]()) { amounts, paakto in
            if let amount = amountFormatter.number(from: paakto.amount)?.doubleValue {
                amounts[paakto.type, default: 0.0] += amount
            }
        }
        if let mostSpent = amounts.max(by: { $0.value < $1.value }) {
            return (mostSpent.key, String(format: "%.2f", mostSpent.value))
        }
        return (nil, "")
    }

    // Total amount spent across all items
    var totalAmountSpent: Double {
        let amountFormatter = NumberFormatter()
        amountFormatter.numberStyle = .decimal

        return self.reduce(0.0) { total, paakto in
            if let amount = amountFormatter.number(from: paakto.amount)?.doubleValue {
                return total + amount
            }
            return total
        }
    }

    // Average rating
    var averageRating: Double {
        let ratings = self.compactMap { $0.rating.ratingValue }
        guard !ratings.isEmpty else { return 0.0 }
        return ratings.reduce(0, +) / Double(ratings.count)
    }

    var averageRatingType: RatingType? {
        let ratings = self.compactMap { $0.rating.ratingValue }
        guard !ratings.isEmpty else { return nil }
        let averageValue = ratings.reduce(0, +) / Double(ratings.count)
        return RatingType.from(value: averageValue)
    }

    // Highest rated place
    var highestRatedPlace: Place? {
        let ratings = self.reduce(into: [Place: [RatingType]]()) { result, paakto in
            result[paakto.place, default: []].append(paakto.rating)
        }

        let averageRatings = ratings.mapValues { ratings -> Double in
            let ratingValues = ratings.compactMap { $0.ratingValue }
            return ratingValues.reduce(0, +) / Double(ratingValues.count)
        }

        return averageRatings.max { $0.value < $1.value }?.key
    }
}



//// Extension for array of Paakto to add computed properties
//extension Array where Element == Paakto {
//    
//    // Most visited type
//    var mostVisitedType: DateType? {
//        let counts = self.reduce(into: [DateType: Int]()) { counts, paakto in
//            counts[paakto.type, default: 0] += 1
//        }
//        return counts.max { $0.value < $1.value }?.key
//    }
//    
//    // Most spent category
//    var mostSpentCategory: DateType? {
//        let amountFormatter = NumberFormatter()
//        amountFormatter.numberStyle = .decimal
//        
//        let amounts = self.reduce(into: [DateType: Double]()) { amounts, paakto in
//            if let amount = amountFormatter.number(from: paakto.amount)?.doubleValue {
//                amounts[paakto.type, default: 0.0] += amount
//            }
//        }
//        return amounts.max { $0.value < $1.value }?.key
//    }
//    
//    // Average rating
//    var averageRating: Double {
//        let ratings = self.compactMap { $0.rating.ratingValue }
//        guard !ratings.isEmpty else { return 0.0 }
//        return ratings.reduce(0, +) / Double(ratings.count)
//    }
//    
//    var averageRatingType: RatingType? {
//        let ratings = self.compactMap { $0.rating.ratingValue }
//        guard !ratings.isEmpty else { return nil }
//        let averageValue = ratings.reduce(0, +) / Double(ratings.count)
//        return RatingType.from(value: averageValue)
//    }
//
//    // Highest rated place
//    var highestRatedPlace: Place? {
//        let ratings = self.reduce(into: [Place: [RatingType]]()) { result, paakto in
//            result[paakto.place, default: []].append(paakto.rating)
//        }
//        
//        let averageRatings = ratings.mapValues { ratings -> Double in
//            let ratingValues = ratings.compactMap { $0.ratingValue }
//            return ratingValues.reduce(0, +) / Double(ratingValues.count)
//        }
//        
//        return averageRatings.max { $0.value < $1.value }?.key
//    }
//}
//
