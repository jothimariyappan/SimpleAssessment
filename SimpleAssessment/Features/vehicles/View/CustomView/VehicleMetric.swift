//
//  VehicleMetric.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import SwiftUI

struct VehicleMetric {
    enum MetricType {
        case battery
        case range
    }

    let type: MetricType
    let value: Double

    var title: String {
        switch type {
        case .battery:
            "\(Int(value))%"
        case .range:
            "\(Int(value)) km"
        }
    }

    var subtitle: String {
        switch type {
        case .battery: AppConstant.Text.battery
        case .range: AppConstant.Text.range
        }
    }

    var icon: String {
        switch type {
        case .battery:
            switch value {
            case 0..<40: AppConstant.SystemImages.battery25
            case 40..<60: AppConstant.SystemImages.battery50
            case 60..<80: AppConstant.SystemImages.battery75
            default: AppConstant.SystemImages.battery100
            }

        case .range:
            AppConstant.SystemImages.gaugeopenwith
        }
    }

    var color: Color {
        switch type {
        case .battery:
            switch value {
            case 0..<20: AppConstant.Colors.red
            case 20..<40:  AppConstant.Colors.orange
            case 40..<60:  AppConstant.Colors.yellow
            default:  AppConstant.Colors.green
            }

        case .range:
            AppConstant.Colors.blue
        }
    }
}

struct VehicleMetricView: View {

    let metric: VehicleMetric

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: metric.icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(metric.color.gradient)
                .frame(width: 34)

            VStack(alignment: .leading, spacing: 2) {
                Text(metric.title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.primary)

                Text(metric.subtitle)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(.secondary)
            }
        }
    }
}
#Preview {
    VehiclesListView()
}
