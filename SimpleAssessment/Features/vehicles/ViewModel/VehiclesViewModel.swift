//
//  vehiclesViewModel.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import Combine
import SwiftUI

enum DataLoadState<T> {
    case idle
    case loading
    case loaded(T)
    case failed(String)
    
    var hasData: Bool {
        if case .loaded = self { return true }
        return false
    }
}
class VehiclesViewModel: ObservableObject {

    @Published private(set) var vehicleDetail: DataLoadState<Vehicle> = .idle
    @Published private(set) var vehicles: DataLoadState<[Vehicle]> = .idle
    private(set) var tempvehicles: [Vehicle] = []
    @Published var currentDate: Date = .init()
    
    @Published private(set) var islLoading = false
    @Published private(set) var isLoadingNextPage = false
    @Published private(set) var hasMore = true

    private var page = 1
    
    private var interactor: VehicleInteractorprotocol?
    private var cancellables: Set<AnyCancellable> = []
    
    init(interactor: VehicleInteractorprotocol? = VehicleInteractor()) {
        self.interactor = interactor
    }
}


//MARK: - vehicles list api calls
extension VehiclesViewModel {
    ///`  fetch all vehicles
   private func fetchVehicles(page:Int = 1,isNextPage: Bool = false) {
        guard let interactor else {
            vehicles = .failed("No interactor")
            isLoadingNextPage = false
            return
        }
        interactor.getVehicles(pageindex: page)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self else { return }
                
                if case .failure(let error) = completion {
                    Logger.error("Failed to fetch vehicles: \(error.localizedDescription)")
                    if !self.vehicles.hasData {
                        self.vehicles = .failed(error.localizedDescription)
                    }
                    self.isLoadingNextPage = false
                }
            } receiveValue: { [weak self] responseModel in
                guard let self else { return }
                guard let data = responseModel.vehicles else { return }
                
                if isNextPage  {
                    tempvehicles.append(contentsOf: data)
                }else{
                    tempvehicles = data
                }
                self.vehicles = .loaded(tempvehicles)

                self.isLoadingNextPage = false
                self.page += 1
                self.hasMore = responseModel.hasNext ?? false
            }.store(in: &cancellables)
        
    }
    
    ///`  - Initial API / Refresh
    func loadVehicles() {
        
        guard !isLoadingNextPage else { return }
        
        page = 1
        hasMore = true
        vehicles = .loading
        fetchVehicles(page: 1, isNextPage: false)
    }
    
    ///` - Pagination
    func loadMore(model: Vehicle) {
        Logger.console("Vehicle Model ID: \(model.id ?? 0)")
        guard tempvehicles.isThresholdItem(offset: 2, item: model) else { return }
        

        Logger.console("Pagination threshold reached for Vehicle ID: \(model.id ?? 0)")
        guard !isLoadingNextPage, hasMore else { return }
          
        isLoadingNextPage = true
        fetchVehicles(page: page, isNextPage: true)
    }
}
//MARK: - vehicle detail api call
extension VehiclesViewModel {
    
    func fetchvehicleDetails(vehicleId: Int) {
        self.vehicleDetail = .loading
        guard let interactor else {
            vehicleDetail = .failed("Failed to fetch vehicles due to interactor is nil")
            return
        }
        interactor.getVehiclesDetails(vehicleId: vehicleId)
            .sink { [weak self] completion in
                guard let self else { return }
                if case .failure(let error) = completion {
                    Logger.error("Failed to fetch vehicles: \(error.localizedDescription)")
                    self.vehicleDetail = .failed("Failed to fetch vehicle details")
                }
            } receiveValue: { [weak self] vehiclemodel in
                guard let self else { return }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5){
                    self.vehicleDetail = .loaded(vehiclemodel)
                    self.currentDate = Date()
                }
            }.store(in: &cancellables)

    }
}
