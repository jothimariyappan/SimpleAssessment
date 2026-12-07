//
//  PrescriptionRoutesV2.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import Foundation

enum VehicleRoutes : Hashable {
    case push(pushDestination)
    case modal(modelDestination)

    enum pushDestination:Hashable{
        case vehicledetail(id:Int)
        
    }
    enum modelDestination:Hashable{
        case vehicledetail(id:Int)
        
    }
   
}

extension VehicleRoutes.modelDestination:Identifiable{
    var id: String {
        switch self {
        case .vehicledetail: return "createPrescription"
        }
    }
}
