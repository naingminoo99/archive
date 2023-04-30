//
//  ResortView.swift
//  SnowSeeker
//
//  Created by Ryan on 30/4/23.
//

import SwiftUI

struct ResortView: View {
    
    let resort : Resort
    @Environment (\.horizontalSizeClass) var sizeClass
    @Environment (\.dynamicTypeSize) var typeClass
    @EnvironmentObject var favourite : Favourites
    @State private var isShowingAlert = false
    @State private var selectedFacility : Facility?
    
    var body: some View {
        ScrollView {
            VStack (alignment: .leading, spacing: 0) {
                Image(decorative: resort.id)
                    .resizable()
                    .scaledToFit()
                
                HStack {
                    if sizeClass == .compact && typeClass > .large {
                        VStack (spacing: 10) { ResortDetailView(resort: resort)}
                        VStack (spacing: 10) { SkiDetailView(resort: resort)}
                    } else {
                        ResortDetailView(resort: resort)
                        SkiDetailView(resort: resort)
                    }
                }
                .padding(.vertical)
                .background(.primary.opacity(0.1))
                
                Group {
                    Text(resort.description)
                        .padding(.vertical)

                    Text("Facilities")
                        .font(.headline)
                    HStack {
                        ForEach(resort.facilityType) { facility in
                            Button {
                                isShowingAlert = true
                                selectedFacility = facility
                            } label: {
                                facility.icon
                                    .font(.largeTitle)
                            }
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
        .navigationTitle("\(resort.name), \(resort.country)")
        .navigationBarTitleDisplayMode(.inline)
        .alert(selectedFacility?.name ?? "More information", isPresented: $isShowingAlert, presenting: selectedFacility) { _ in
        } message : { facility in
            Text(facility.description)
        }
    }
}

struct ResortView_Previews: PreviewProvider {
    static var previews: some View {
        ResortView(resort: Resort.example)
    }
}
