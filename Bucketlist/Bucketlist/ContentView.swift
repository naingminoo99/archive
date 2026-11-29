//
//  ContentView.swift
//  Bucketlist
//
//  Created by Ryan on 4/4/23.
//

import MapKit
import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = ViewModel()
    
    var body: some View {
        // Wrap ZStack
        ZStack {
            Map(coordinateRegion: $viewModel.mapRegion, annotationItems:viewModel.locations) { location in
                MapAnnotation(coordinate: location.coordinate) {
                    VStack{
                        Image(systemName: "mappin.circle.fill")
                            .frame(width: 44, height: 44)
                            .background(.ultraThinMaterial)
                            .foregroundColor(.red)
                            .clipShape(Circle())
                    }
                    .onTapGesture{
                        viewModel.selectedLocation = location
                    }
                }
            }
                .ignoresSafeArea()
            
            Circle()
                .fill(.blue)
                .opacity(0.4)
                .frame(width: 32, height: 32)

            
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button {
                        viewModel.addLocation()
                    } label: {
                        Image(systemName: "plus")
                            .padding()
                            .background(.thickMaterial)
                            .foregroundStyle(.secondary)
                            .font(.title)
                            .clipShape(Circle())
                            .padding(.trailing)
                    }
                }
            }
        }
        .sheet(item: $viewModel.selectedLocation) { place in
            EditView(location: place) {
                viewModel.updateLocation(location: $0)
            }
        }
        // End ZStack
    }
    
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
