//
//  BikeStatusBadge.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import SwiftUI

struct BikeStatusBadge: View {

    enum Status {
        case online
        case offline
        
        init(apiValue: String?) {
               switch apiValue?.uppercased() {
               case "ONLINE":
                   self = .online

               case "OFFLINE":
                   self = .offline

               default:
                   self = .offline
               }
           }

        var title: String {
            switch self {
            case .online: AppConstant.Text.online
            case .offline: AppConstant.Text.offline
            }
        }

        var color: Color {
            switch self {
            case .online:  AppConstant.Colors.green
            case .offline:  AppConstant.Colors.red
            }
        }
    }

    let status: Status

    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(status.color.gradient)
                .frame(width: 8, height: 8)

            Text(status.title)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundStyle(status.color.gradient)
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 4)
        .background(status.color.opacity(0.12).gradient)
        .clipShape(Capsule())
    }
}
