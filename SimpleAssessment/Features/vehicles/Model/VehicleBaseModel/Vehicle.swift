//
//  Vehicle.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import Foundation

struct Vehicle: Codable,Identifiable {
    let id: Int?
    let name: String?
    let model: String?
    let battery: Int?
    let rangeValue: Int?
    let speed: Int?
    let odometer: Int?
    let status: String?
    let imageURL: String?
    let lastUpdated: String?

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case model
        case battery
        case rangeValue = "range"
        case speed
        case odometer
        case status
        case lastUpdated
        case imageURL
    }
}
