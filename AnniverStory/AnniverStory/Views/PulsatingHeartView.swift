//
//  PulsatingHeartView.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import SwiftUI

struct PulsatingHeartView: View {
    @State private var isAnimating = false
    
    let font = Font.subheadline

    var body: some View {
        Image(systemName: "heart.fill")
            .font(font)
            .foregroundColor(.red)
            .scaleEffect(isAnimating ? 1.5 : 1.0)
            .onAppear {
                withAnimation(Animation.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) {
                    isAnimating = true
                }
            }
    }
}

struct PulsatingHeartView_Previews: PreviewProvider {
    static var previews: some View {
        PulsatingHeartView()
    }
}
