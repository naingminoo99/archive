//
//  PaaktoCell.swift
//  Jalan Jalan
//
//  Created by Ryan on 4/6/24.
//

import SwiftUI
import DataProvider

struct PaaktoCell: View {
    
    let paakto: Paakto
    
    init(_ paakto: Paakto) {
        self.paakto = paakto
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text(paakto.place.name)
                    .font(.headline)
                Spacer()
                paakto.type.tagView
            }
            Text(paakto.formattedDate)
                .font(.subheadline)
                .fontDesign(.monospaced)
            Text(paakto.note)
                .lineLimit(2)
                .font(.callout)
                .foregroundColor(.primary)
            
            Text(paakto.rating.title)
                .font(.subheadline)

//            HStack {
//                Spacer()
//                ForEach(0..<5) { star in
//                    Image(systemName: star < Int(paakto.rating) ? "star.fill" : "star")
//                        .foregroundColor(.yellow)
//                }
//            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(gradient)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .shadow(radius: 0.5)
    }
    
    // gradident
    var gradient: some View {
        LinearGradient(
            gradient: Gradient(
                colors: [
                    .backgroundCard,
//                    .backgroundCard,
                     paakto.type.backgroundColor
                ]
            ),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

#Preview {
    PaaktoCell(Paakto.dummy)
        .modelContainer(DataProvider.shared.previewContainer)
    
}
