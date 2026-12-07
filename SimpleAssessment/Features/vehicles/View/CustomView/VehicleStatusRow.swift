//
//  VehicleStatusRow.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import SwiftUI

struct VehicleStatusRow: View {
    
    let status: BikeStatusBadge.Status
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: AppConstant.SystemImages.wifi)
                .font(.system(size: 17))
                .foregroundStyle(status.color)
                .frame(width: 24)
            
            Text(AppConstant.Text.ConnectionStatus)
                .font(.system(size: 15, weight: .medium))
            
            Spacer()
            
            BikeStatusBadge(status: status)
        }
        .padding(.vertical, 4)
    }
}
