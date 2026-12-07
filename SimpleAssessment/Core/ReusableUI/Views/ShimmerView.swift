//
//  ShimmerView.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import SwiftUI

struct ShimmerView: View {
    
    @State private var startPoint: UnitPoint = .init(x: -1.8, y: -1.2)
    @State private var endPoint: UnitPoint = .init(x: 0, y: -0.2)
    
    private var gradientColors = [Color.blue.opacity(0.2), Color.white.opacity(0.2), Color.blue.opacity(0.2)]
    
    var body: some View {
        LinearGradient(colors: gradientColors, startPoint: startPoint, endPoint: endPoint)
            .task {
                // task automatically cancels when view disappears
                withAnimation(.easeInOut(duration: 1).repeatForever(autoreverses: false)) {
                    startPoint = .init(x: 1, y: 1)
                    endPoint = .init(x: 2.2, y: 2.2)
                }
            }
    }
}

#Preview {
    ShimmerEffect(height: 100, count: 5)
        
}



struct ShimmerEffect: View {

    var height: CGFloat = 100
    var count: Int = 5

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 12) {
                ForEach(0..<max(0, count), id: \.self) { _ in
                    ShimmerView()
                        .frame(height: height)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 12)
                        )
                }
            }
            
        }
        .scrollContentBackground(.visible)
    }
}
