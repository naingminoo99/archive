//
//  ContentView.swift
//  Bucketlist
//
//  Created by Ryan on 4/4/23.
//

import MapKit
import SwiftUI

struct ContentView: View {
    
    @State private var mapRegion = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 50, longitude: 0), span: MKCoordinateSpan(latitudeDelta: 25, longitudeDelta: 25))
    
    var body: some View {
        ZStack {
            Map(coordinateRegion: $mapRegion)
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
                        //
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
    }
    
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
