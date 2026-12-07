//
//  AllcaughtView.swift
//  SimpleAssessment
//
//  Created by Jo on 12/7/26.
//

import SwiftUI

struct AllcaughtView: View {
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: AppConstant.SystemImages.checkmarkcirclefill)
                .font(.title2)
                .foregroundStyle(.green)

            Text(AppConstant.Messages.allVehiclesLoaded)
                .font(.subheadline)
                .fontWeight(.semibold)

            Text(AppConstant.Messages.noMoreVehicles)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
    }
}
