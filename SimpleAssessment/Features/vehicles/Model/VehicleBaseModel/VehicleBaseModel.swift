//
//  VehicleBaseModel.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import Foundation

struct VehicleBaseModel: Codable {
    let pageNumber: Int?
    let pageSize: Int?
    let totalRecords: Int?
    let totalPages: Int?
    let hasNext: Bool?
    let vehicles: [Vehicle]?
}


