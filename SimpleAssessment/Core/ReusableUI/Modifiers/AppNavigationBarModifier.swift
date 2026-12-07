//
//  AppNavigationBarModifier.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import SwiftUI

struct AppNavigationBarModifier: ViewModifier {
    let title: String
    let showBackButton: Bool
    let coordinator: any Coordinator
    let padding: CGFloat?
    let poptoRoot: Bool
    @State private var isBackButtonDisabled = false

    func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbarBackground(.clear, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(nil, for: .navigationBar)
            .toolbar {
                
                // BACK BUTTON
                if showBackButton {
                    ToolbarItem(placement: .topBarLeading) {
                        Button(action: {
                            guard !isBackButtonDisabled else { return }
                            isBackButtonDisabled = true
                            Haptic.shared.impact()
                            if poptoRoot {
                                coordinator.popToRoot()
                            } else {
                                coordinator.pop(1)
                            }
                            
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                                isBackButtonDisabled = false
                            }
                        }) {
                            Image(systemName: AppConstant.SystemImages.chevronleft)
                                .foregroundColor(.primary)

                        }
                    }
                }
            }
    }
}


extension View {
    func AppNavigationBar(
        title: String,
        showBackButton: Bool = true,
        coordinator: any Coordinator,
        padding: CGFloat? = nil,
        poptoRoot: Bool = false
    ) -> some View {
        self.modifier(
            AppNavigationBarModifier(
                title: title,
                showBackButton: showBackButton,
                coordinator: coordinator,
                padding: padding,
                poptoRoot: poptoRoot,
            )
        )
    }
}
