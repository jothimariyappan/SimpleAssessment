//
//  NoInternetView.swift
//  SimpleAssessment
//
//  Created by Jo on 12/7/26.
//

import SwiftUI

struct NoInternetView: View {
    
    var body: some View {
        VStack(spacing: 0) {
            
            Spacer(minLength: 10)
            
            // Wi-Fi icon
            Image(systemName:AppConstant.SystemImages.wifiexclamationmark)
                .font(.system(size: 62, weight: .medium))
                .foregroundStyle(.primary)
             
            // Title
            Text(AppConstant.Messages.nointernetconnection)
                .font(.system(size: 24,weight: .semibold))
                .foregroundStyle(.primary)
                .multilineTextAlignment(.center)
                .padding(.top, 24)
            
            // Description
            Text(AppConstant.Messages.checkinternetconnection)
                .font(.system(size: 17,weight: .regular))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.top, 12)
            
            
            Spacer()
            // Bottom status button
            Text(AppConstant.Messages.waintingForInternet)
                .font(.system(size: 14,weight: .medium))
                .padding(.vertical, 12)
                .foregroundStyle(Color.white)
                .frame(maxWidth: .infinity)
                .background(Color.blue)
                .clipShape(Capsule())
            
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 20)
        
        
        
    }
}
