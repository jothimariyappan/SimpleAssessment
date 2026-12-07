//
//  vehicleInteractor.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import Combine
import Alamofire

protocol VehicleInteractorprotocol {
    
    func getVehicles(pageindex:Int) -> AnyPublisher<VehicleBaseModel, AFError>
    
    func getVehiclesDetails(vehicleId:Int) -> AnyPublisher<Vehicle, AFError>
    
}

class VehicleInteractor: VehicleInteractorprotocol {
    
    func getVehicles(pageindex:Int) -> AnyPublisher<VehicleBaseModel, Alamofire.AFError> {
        NetworkService.shared.makeApiCall(to: VehicleBase.getvehicles(page: pageindex), method: .get)
    }
    
    func getVehiclesDetails(vehicleId:Int) -> AnyPublisher<Vehicle, Alamofire.AFError> {
        NetworkService.shared.makeApiCall(to: VehicleBase.getvehicledetails(id: vehicleId), method: .get)
    }
    
    
}
