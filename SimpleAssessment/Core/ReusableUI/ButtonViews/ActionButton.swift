//
//  ActionButton.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import SwiftUI

struct ActionButton: View {
    let title: String
    let image: Image
    var callback: () -> Void = {}
    @State private var isDisabled = false
    var body: some View {
        Button {
            guard !isDisabled else { return }
            isDisabled = true
            Haptic.shared.impact()
            callback()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                isDisabled = false
            }
        } label: {
            HStack(spacing: 10) {
                image
                Text(title)
            }
            .font(.system(size: 14,weight: .medium))
            .foregroundStyle(Color.white)
            
            .frame(height: 50)
            .frame(maxWidth: .infinity)
            .background {
                RoundedRectangle(cornerRadius: 32)
                    .fill(Color.blue.gradient)
            }
            .clipShape(RoundedRectangle(cornerRadius: 32))
        }
        .disabled(isDisabled)
    }
}