//
//  NetworkEndpoint.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import Foundation

protocol NetworkEndpoint {
    
    var baseURL: String { get }
    var path : String { get }
    
}

extension NetworkEndpoint {
    
    var endPoint: String {
        return baseURL + path
    }
}
enum VehicleBase: NetworkEndpoint {
    
    var baseURL: String {
        URLHandler.baseURL
    }
    
    case getvehicles(page:Int)
    case getvehicledetails(id:Int)
    
    var path: String {
        switch self {
        case .getvehicles(page: let pageindex):
            return "/vehicles/page\(pageindex).json"
        case .getvehicledetails(id: let id):
            return "/vehicle-details/\(id).json"
        }
    }
}
