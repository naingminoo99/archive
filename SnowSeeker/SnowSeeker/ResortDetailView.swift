//
//  ResortDetailView.swift
//  SnowSeeker
//
//  Created by Ryan on 30/4/23.
//

import SwiftUI

struct ResortDetailView: View {
    
    let resort : Resort
    
    var body: some View {
        Group {
            VStack {
                Text("Size")
                    .font(.caption.bold())
                Text(resort.resortSize)
                    .font(.title3)
            }

            VStack {
                Text("Price")
                    .font(.caption.bold())
                Text(resort.priceIndicator)
                    .font(.title3)
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct ResortDetailView_Previews: PreviewProvider {
    static var previews: some View {
        ResortDetailView(resort: Resort.example)
    }
}
