//
//  VerticleLabelButtonStyle.swift
//  Jalan Jalan
//
//  Created by Ryan on 6/6/24.
//

import SwiftUI

struct CustomRoundedButton: ButtonStyle {
    func makeBody(
        configuration: Configuration
    ) -> some View {
        configuration.label
            .foregroundStyle(.labelReversed)
            .padding(10)
            .background(
                configuration.isPressed ? .accent.opacity(0.5) : .accent
            )
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 15,
                    style: .continuous
                )
            )
    }
}

extension ButtonStyle where Self == CustomRoundedButton {
    static var customVerticle: CustomRoundedButton {
        CustomRoundedButton()
    }
}
