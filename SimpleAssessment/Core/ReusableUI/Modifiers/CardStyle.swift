//
//  CardStyle.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import SwiftUI

public struct CardStyle: ViewModifier {

    private let backgroundColor: Color
    private let strokeColor: Color
    private let strokeLineWidth: CGFloat
    private let cornerRadius: CGFloat

    // Shadow configuration
    private let shadowColor: Color
    private let shadowRadius: CGFloat
    private let shadowX: CGFloat
    private let shadowY: CGFloat

    public init(
        backgroundColor: Color = Color(.systemBackground),
        strokeColor: Color = Color.gray.opacity(0.15),
        strokeLineWidth: CGFloat = 0.5,
        cornerRadius: CGFloat = 12,
        shadowColor: Color = Color.black.opacity(0.05),
        shadowRadius: CGFloat = 8,
        shadowX: CGFloat = 0,
        shadowY: CGFloat = 3
    ) {
        self.backgroundColor = backgroundColor
        self.strokeColor = strokeColor
        self.strokeLineWidth = strokeLineWidth
        self.cornerRadius = cornerRadius
        self.shadowColor = shadowColor
        self.shadowRadius = shadowRadius
        self.shadowX = shadowX
        self.shadowY = shadowY
    }

    public func body(content: Content) -> some View {
        content
            .background {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(backgroundColor)
            }
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(strokeColor, lineWidth: strokeLineWidth)
            }
            .shadow(
                color: shadowColor,
                radius: shadowRadius,
                x: shadowX,
                y: shadowY
            )
    }
}

public extension View {

    func cardStyle(
        backgroundColor: Color = Color(.systemBackground),
        strokeColor: Color = Color.gray.opacity(0.15),
        strokeLineWidth: CGFloat = 0.5,
        cornerRadius: CGFloat = 12,
        shadowColor: Color = Color.black.opacity(0.05),
        shadowRadius: CGFloat = 8,
        shadowX: CGFloat = 0,
        shadowY: CGFloat = 3
    ) -> some View {
        modifier(
            CardStyle(
                backgroundColor: backgroundColor,
                strokeColor: strokeColor,
                strokeLineWidth: strokeLineWidth,
                cornerRadius: cornerRadius,
                shadowColor: shadowColor,
                shadowRadius: shadowRadius,
                shadowX: shadowX,
                shadowY: shadowY
            )
        )
    }
}
