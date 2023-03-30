//
//  DetailView.swift
//  BookWorm
//
//  Created by Ryan on 30/3/23.
//

import SwiftUI

struct DetailView: View {
    
    let book : Book
    
    var body: some View {
        
        ScrollView {
            ZStack(alignment: .bottomTrailing) {
                let genre = book.genre ?? ""
                Image("genre-\(genre.lowercased())")
                    .resizable()
                    .scaledToFit()
                
                Text(genre.uppercased())
                    .font(.caption)
                    .fontWeight(.black)
                    .padding(8)
                    .foregroundColor(.white)
                    .background(.black.opacity(0.75))
                    .clipShape(Capsule())
                    .offset(x: -5,y: -5)
            }
            
            Text(book.author ?? "unknown")
                .font(.title)
                .foregroundColor(.secondary)
            
            Text(book.review ?? "no review")
                .padding()
            
            RatingView(rating: .constant(Int(book.rating)))
                .font(.largeTitle)
        }
        .navigationTitle(book.title ?? "Unknown Book")
        .navigationBarTitleDisplayMode(.inline)
    }
}
