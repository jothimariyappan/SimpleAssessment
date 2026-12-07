//
//  VehiclesListView.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import SwiftUI

struct VehiclesListView: View {
    @StateObject var viewModel = VehiclesViewModel()
    @StateObject var coordinator = VehicleCoordinator()
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            ZStack {
                Color(uiColor: .systemBackground).ignoresSafeArea()
                VStack {
                    switch viewModel.vehicles {
                    case .idle:
                        EmptyView()
                    case .loading:
                        ShimmerEffect(height: 110, count: 5)
                            .safeAreaPadding(.horizontal)
                            .padding(.top)
                    case .loaded(let data):
                        // lazy list view
                        List {
                            ForEach(data, id: \.id) { vehicle in
                                VehicleCardView(model: vehicle)
                                    .onTapAction {
                                        if let id = vehicle.id {
                                            coordinator.push(.vehicledetail(id: id))
                                        }
                                    }
                                    .onAppear(perform: {
                                        viewModel.loadMore(model:vehicle)
                                    })
                                    .listRowSeparator(.hidden)
                                    .listRowInsets(
                                        EdgeInsets(
                                            top: 10,
                                            leading: 15,
                                            bottom: 10,
                                            trailing: 15
                                        )
                                    )
                            }
                            
                            // Next page loadeding
                            if viewModel.isLoadingNextPage {
                                ProgressView {
                                    Text(AppConstant.Messages.loadingVehicles)
                                }
                                .frame(maxWidth: .infinity,alignment: .center)
                            }
                            // All pages loaded
                            if !viewModel.hasMore && !data.isEmpty {
                                AllcaughtView()
                            }
                            
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.visible)
                        .scrollIndicators(.hidden)
                        .refreshable {
                            viewModel.loadVehicles()
                        }

                    case .failed(_):
                        ContentUnavailableView {
                               Label(
                                AppConstant.Messages.unableToLoadVehiclelist,
                                systemImage: AppConstant.SystemImages.wifiexclamationmark
                               )
                           } description: {
                               Text(
                                AppConstant.Messages.networkError
                               )
                           } actions: {
                               Button {
                                   Haptic.shared.impact()
                                   viewModel.loadVehicles()
                               } label: {
                                   Label(
                                    AppConstant.ButtonTitles.retry,
                                    systemImage:AppConstant.SystemImages.arrowclockwise
                                   )
                               }
                               .buttonStyle(.borderedProminent)
                               .tint(AppConstant.Colors.blue)
                           }
                    }
                }
                .task { setup() }
                .navigationDestination(for: VehicleRoutes.pushDestination.self) { page in
                    coordinator.buildView(for: page)
                        .environmentObject(viewModel)
                        .environmentObject(coordinator)
                }
                .navigationTitle(AppConstant.Brand.appName)
                .navigationBarTitleDisplayMode(.large)
                
            }
            
        }
    }

    
    private func setup(){
        guard !viewModel.vehicles.hasData else { return }
        viewModel.loadVehicles()
    }
    
}





#Preview {
    VehiclesListView()
}
