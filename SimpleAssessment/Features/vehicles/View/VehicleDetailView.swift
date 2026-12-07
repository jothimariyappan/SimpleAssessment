//
//  VehicleDetailView.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import SwiftUI


struct VehicleDetailView: View {
    let vehicleid: Int
    @EnvironmentObject var viewModel: VehiclesViewModel
    @EnvironmentObject var coordinator: VehicleCoordinator
    private var displayDate: String {
        viewModel.currentDate.formatted(date: .abbreviated, time: .shortened)
    }
    var body: some View {
        ZStack {
            Color(uiColor: .systemBackground).ignoresSafeArea()
            
           
            VStack {

                switch viewModel.vehicleDetail {
                case .idle:
                    EmptyView()
                case .loading:
                    ShimmerEffect(height: 150, count: 3)
                        .safeAreaPadding(.horizontal)
                case .loaded(let vehicleDetail):
                    
                    // List
                    List {
                     
                        Section(AppConstant.SectionTitles.vehicleDetails) {
                            VehicleDetailRow(
                                icon: AppConstant.SystemImages.moped,
                                title: AppConstant.VehicleFields.vehicleName,
                                value: vehicleDetail.name ?? "NA",
                                iconColor:  AppConstant.Colors.gray
                            )
                            
                            VehicleDetailRow(
                                icon: AppConstant.SystemImages.info,
                                title: AppConstant.VehicleFields.model,
                                value: vehicleDetail.model ?? "NA",
                                iconColor:  AppConstant.Colors.blue
                            )
                            
                        }
                        Section(AppConstant.SectionTitles.vehiclePerformance) {

                            VehicleDetailRow(
                                icon: AppConstant.SystemImages.battery75,
                                title: AppConstant.VehicleFields.batteryPercentage,
                                value: "\(vehicleDetail.battery ?? AppConstant.Defaults.batteryPercentage)%",
                                iconColor: AppConstant.Colors.green
                            )

                            VehicleDetailRow(
                                icon: AppConstant.SystemImages.location,
                                title: AppConstant.VehicleFields.estimatedRange,
                                value: "\(vehicleDetail.rangeValue ?? AppConstant.Defaults.range) km",
                                iconColor: AppConstant.Colors.purple
                            )

                            VehicleDetailRow(
                                icon: AppConstant.SystemImages.speedometer,
                                title: AppConstant.VehicleFields.currentSpeed,
                                value: "\(vehicleDetail.speed ?? AppConstant.Defaults.speed) km/h",
                                iconColor: AppConstant.Colors.blue
                            )

                            VehicleDetailRow(
                                icon: AppConstant.SystemImages.odometer,
                                title: AppConstant.VehicleFields.odometer,
                                value: "\(vehicleDetail.odometer ?? AppConstant.Defaults.odometer) km"
                            )
                        }
                        
                        Section(AppConstant.SectionTitles.vehicleConnectivity) {
                            VehicleStatusRow(status: .init(apiValue: vehicleDetail.status))
                            
                            VehicleDetailRow(
                                icon: AppConstant.SystemImages.clock,
                                title: AppConstant.VehicleFields.lastUpdated,
                                value: displayDate
                            )
                        }
                    }
                    .listStyle(.automatic)
                    .scrollContentBackground(.visible)
                    .scrollIndicators(.hidden)

                case .failed(_):
                    
                    ContentUnavailableView {
                        Label(
                            AppConstant.Messages.unableToLoadVehicle,
                            systemImage: AppConstant.SystemImages.exclamationmarktriangle
                        )
                    } description: {
                        Text(AppConstant.Messages.networkError)
                    } actions: {
                        Button {
                            Haptic.shared.impact()
                            viewModel.fetchvehicleDetails(vehicleId: vehicleid)
                        } label: {
                            Label(
                                AppConstant.ButtonTitles.retry,
                                systemImage: AppConstant.SystemImages.arrowclockwise
                            )
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(AppConstant.Colors.blue)
                    }
                }
              
               
                
            }
            
            .AppNavigationBar(title: AppConstant.ScreenTitles.vehicleDetails, coordinator: coordinator)
        
            .task {
                viewModel.fetchvehicleDetails(vehicleId: vehicleid)
            }
            .safeAreaBar(edge: .bottom) {
                if viewModel.vehicleDetail.hasData {
                    ActionButton(title:AppConstant.ButtonTitles.refresh, image: .init(systemName: AppConstant.SystemImages.arrowclockwise)) {
                        viewModel.fetchvehicleDetails(vehicleId: vehicleid)
                    }
                    .safeAreaPadding(.horizontal)
                }
            }
        }
    }
}





#Preview {
    NavigationStack {
        VehicleDetailView(vehicleid: 20)
            .environmentObject(VehiclesViewModel())
            .environmentObject(VehicleCoordinator())
    }
   
}
