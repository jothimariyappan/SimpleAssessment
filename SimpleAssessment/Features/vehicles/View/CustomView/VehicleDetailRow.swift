//
//  VehicleDetailRow.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import SwiftUI

struct VehicleDetailRow: View {
    
    let icon: String
    let title: String
    let value: String
    var iconColor: Color = .secondary
    
    var body: some View {
        HStack(spacing: 12) {
            
            Image(systemName: icon)
                .font(.system(size: 17))
                .foregroundStyle(iconColor.gradient)
                .frame(width: 22)
            
            Text(title)
                .font(.system(size: 14, weight: .medium))
            
            Spacer()
            
            Text(value)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.primary)
        }
        .padding(.vertical, 4)
    }
}
