//
//  OnTapWithHapticModifier.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import SwiftUI
import UIKit

struct OnTapWithHapticModifier: ViewModifier {
    let style: UIImpactFeedbackGenerator.FeedbackStyle
    let action: () -> Void

    func body(content: Content) -> some View {
        content
            .contentShape(Rectangle())
            .onTapGesture {
                Haptic.shared.impact(style)
                action()
            }
    }
}
extension View {
    func onTapAction(
        haptic style: UIImpactFeedbackGenerator.FeedbackStyle = .medium,
        _ action: @escaping () -> Void
    ) -> some View {
        modifier(OnTapWithHapticModifier(style: style, action: action))
    }
}
