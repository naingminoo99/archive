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
            HStack {
                Spacer()
                ForEach(0..<5) { star in
                    Image(systemName: star < Int(paakto.rating) ? "star.fill" : "star")
                        .foregroundColor(.yellow)
                }
            }
        }
        .padding(10)
        .background(.backgroundCard)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .shadow(radius: 1)
    }
}

#Preview {
    let dataProvider = DataProvider()
    return PaaktoCell(Paakto.dummy)
        .modelContainer(dataProvider.previewContainer)

}
