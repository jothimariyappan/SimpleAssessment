//
//  MockVehicleInteractor.swift
//  SimpleAssessment
//
//  Created by Jo on 12/7/26.
//


import Alamofire
import Combine
import XCTest
@testable import SimpleAssessment

final class MockVehicleInteractor: VehicleInteractorprotocol {

    var getVehiclesCallCount = 0
    var getVehicleDetailsCallCount = 0

    var requestedPages: [Int] = []
    var requestedVehicleIDs: [Int] = []

    var vehiclesResult: Result<VehicleBaseModel, AFError>?
    var vehicleDetailResult: Result<Vehicle, AFError>?

    func getVehicles(pageindex: Int) -> AnyPublisher<VehicleBaseModel, AFError> {

        getVehiclesCallCount += 1
        requestedPages.append(pageindex)

        guard let result = vehiclesResult else {
            fatalError("vehiclesResult not configured in test")
        }

        return Future { promise in
            promise(result)
        }
        .eraseToAnyPublisher()
    }

    func getVehiclesDetails(vehicleId: Int) -> AnyPublisher<Vehicle, AFError> {

        getVehicleDetailsCallCount += 1
        requestedVehicleIDs.append(vehicleId)

        guard let result = vehicleDetailResult else {
            fatalError("vehicleDetailResult not configured in test")
        }

        return Future { promise in
            promise(result)
        }
        .eraseToAnyPublisher()
    }
}

