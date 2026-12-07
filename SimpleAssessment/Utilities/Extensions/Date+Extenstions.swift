//
//  Date+Extenstions.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import Foundation

extension Date {
    func elapsedTime(to end: Date = Date(), decimals: Int = 3) -> Double {
        let diff = end.timeIntervalSince(self)
        let multiplier = pow(10.0, Double(decimals))
        return (diff * multiplier).rounded() / multiplier
    }
}
