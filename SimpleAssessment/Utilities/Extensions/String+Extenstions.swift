//
//  String+Extenstions.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import Foundation

extension String {
    
    func toDate() -> Date? {
        let invalidDates = [
            "0001-01-01T00:00:00",
            "0001-01-01"
        ]
        
        if invalidDates.contains(self) {
            return nil
        }
        
        let formats = [
            "yyyy-MM-dd'T'HH:mm:ss.SSSXXXXX",
            "yyyy-MM-dd'T'HH:mm:ss.SSXXXXX",
            "yyyy-MM-dd'T'HH:mm:ssXXXXX",
            "yyyy-MM-dd'T'HH:mm:ss.SSSZ",
            "yyyy-MM-dd'T'HH:mm:ss.SSZ",
            "yyyy-MM-dd'T'HH:mm:ssZ",
            "yyyy-MM-dd HH:mm:ss Z",
            "yyyy-MM-dd'T'HH:mm:ss",
            "yyyy-MM-dd HH:mm:ss",
            "yyyy-MM-dd",
            "MM-dd-yyyy",
            "MMM / dd / yyyy",
            "yyyy-MM-dd'T'HH:mm:ss.SS"
        ]
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        
        for format in formats {
            formatter.dateFormat = format
            if let date = formatter.date(from: self) {
                return date
            }
        }
        
        return nil
    }
    
}
