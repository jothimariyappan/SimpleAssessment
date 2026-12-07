//
//  VehicleCoordinator.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//



import SwiftUI
import Combine


class VehicleCoordinator : Coordinator {
      
    @Published var path: NavigationPath = NavigationPath()
    @Published var presentedModal : VehicleRoutes.modelDestination?
    
    private var isNavigating = false
    private var lastPushed: VehicleRoutes.pushDestination?
    
    func push(_ route: VehicleRoutes.pushDestination){
        
        guard !isNavigating else {
            print("⚠️ push ignored — navigation already in progress")
            return
        }
        
        guard lastPushed != route else {
            print("⚠️ push ignored — duplicate view \(route)")
            return
        }
        
        isNavigating = true
        lastPushed = route
        
        DispatchQueue.main.async {
            self.path.append(route)
            // Small delay to allow transition to finish before next push
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                self.isNavigating = false
                self.lastPushed = nil
            }
        }
    }
    
    func pop(_ last :Int = 1){
        
        guard last > 0, path.count >= last else {
            print("⚠️ pop(\(last)) ignored — insufficient stack size")
            return
        }
        path.removeLast(last)
    }

    
    func popToRoot(){
        guard !path.isEmpty else {
            print("⚠️ popToRoot ignored — already at root")
            return
        }
        path.removeLast(path.count)
    }
    
    
    func presentModal(_ modal: VehicleRoutes.modelDestination) {
        DispatchQueue.main.async {
            self.presentedModal = modal
        }
    }
    
    func dismissModal(){
        DispatchQueue.main.async {
            self.presentedModal = nil
        }
    }
    
    @ViewBuilder
    func buildView(for page: VehicleRoutes.pushDestination) -> some View {
        switch page {
        case .vehicledetail(let id):
            VehicleDetailView(vehicleid: id)
        }
    }
}
