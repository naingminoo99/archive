//
//  VerticleLabel.swift
//  Jalan Jalan
//
//  Created by Ryan on 3/6/24.
//

import SwiftUI

struct VerticleLabel: View {
    
    let title: String
    let systemImage: String
    
    var body: some View {
        VStack(spacing: 3) {
            Image(systemName: systemImage)
            Text(title)
        }
        .font(.callout)
        .fontWeight(.semibold)
    }
}

struct HorizontalLabel: View {
    
    let title: String
    let systemImage: String
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: systemImage)
            Text(title)
        }
        .font(.callout)
        .fontWeight(.semibold)
    }
}


#Preview {
    Group {
        VerticleLabel(title: "Test", systemImage: "map")
        HorizontalLabel(title: "Test", systemImage: "map")
    }
}
