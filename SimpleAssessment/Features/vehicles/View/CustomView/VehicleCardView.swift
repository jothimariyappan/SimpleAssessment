//
//  VehicleCard.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import SwiftUI

struct VehicleCardView: View {
    let model: Vehicle
    var body: some View {
       HStack {
           // bike image
           VehicleImageView(imageURL: model.imageURL)
           
           VStack(alignment: .leading,spacing: 5) {
               // Name & status
               HStack {
                   Text(model.name ?? "")
                       .font(.headline)
                   Spacer()
                   BikeStatusBadge(status: .init(apiValue: model.status))
                   
               }
               // Model id
               modeltag(model.model ?? "")
             
               // battery & range
               HStack(spacing: 20) {
                   VehicleMetricView(
                    metric: VehicleMetric(type: .battery, value: Double(model.battery ?? 0))
                   )

                   Divider()
                       .frame(height: 25)

                   VehicleMetricView(
                       metric: VehicleMetric(type: .range, value: Double(model.rangeValue ?? 0))
                   )
               }
           }
            
        }
        .padding()
        .cardStyle()
    }
    
    @ViewBuilder
    private func modeltag(_ model: String) -> some View {
        Text("Model : \(model)")
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.secondary)
            .padding(.horizontal, 6)
            .padding(.vertical, 4)
            .background(AppConstant.Colors.gray.opacity(0.1))
            .clipShape(Capsule())
    }
    
    
    
}
