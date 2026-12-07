//
//  SimpleAssessmentApp.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import SwiftUI
import SwiftData

@main
struct SimpleAssessmentApp: App {
    @StateObject private var networkMonitor = NetworkMonitor()
   
    var body: some Scene {
        WindowGroup {
            VehiclesListView()
                .environment(\.isNetworkconnected, networkMonitor.isConnected)
                .environment(\.connectionType, networkMonitor.connectionType)
                .sheet(isPresented: .constant(!(networkMonitor.isConnected ?? true))) {
                    NoInternetView()
                        .presentationDetents([.height(310)])
                               .presentationCornerRadius(32)
                               .presentationBackgroundInteraction(.disabled)
                               .interactiveDismissDisabled()
                }
        }
    }
}
