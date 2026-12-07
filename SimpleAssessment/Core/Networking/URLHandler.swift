//
//  URLHandler.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import Foundation

//MARK: Network Handler Core
class URLHandler {
 
    static var baseURL : String {
        let infoDic = Bundle.main.infoDictionary
        return  infoDic?["APIBaseURL"] as? String ?? ""
    }
     
}
