//
//  AppStrings.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import SwiftUI
import UIKit

//MARK: UI Related Strings

struct AppConstant {

    // MARK: - App Information
    struct Brand {
        static let appName = "Simple"
        static let companyName = "Simple Energy"
    }

    // MARK: - Screen Titles
    struct ScreenTitles {
        static let vehicles = "Vehicles"
        static let vehicleDetails = "Vehicle Details"
    }

    // MARK: - Section Titles
    struct SectionTitles {
        static let vehicleDetails = "Details"
        static let vehiclePerformance = "Performance"
        static let vehicleConnectivity = "Connectivity"
    }
    
    struct Text {
        static let ConnectionStatus = "Connection Status"
        static let battery = "Battery"
        static let range = "Range"
        static let online = "Online"
        static let offline = "Offline"
    }

    // MARK: - Vehicle Field Titles
    struct VehicleFields {
        static let vehicleName = "Vehicle Name"
        static let model = "Model"
        static let batteryPercentage = "Battery Percentage"
        static let estimatedRange = "Estimated Range"
        static let currentSpeed = "Current Speed"
        static let odometer = "Odometer"
        static let connectionStatus = "Connection Status"
        static let lastUpdated = "Last Updated"
    }

    // MARK: - System Images
    struct SystemImages {
        static let moped = "moped.fill"
        static let info = "info.circle"
        static let battery75 = "battery.75percent"
        static let battery25 = "battery.25percent"
        static let battery50 = "battery.50percent"
        static let battery100 = "battery.100percent"
        static let location = "location"
        static let speedometer = "speedometer"
        static let odometer = "gauge.with.dots.needle.50percent"
        static let wifi = "wifi"
        static let wifiexclamationmark = "wifi.exclamationmark"
        static let clock = "clock"
        static let arrowclockwise = "arrow.clockwise"
        static let exclamationmarktriangle = "exclamationmark.triangle"
        static let chevronleft = "chevron.left"
        static let gaugeopenwith = "gauge.open.with.lines.needle.33percent"
        static let checkmarkcirclefill = "checkmark.circle.fill"
    }

    // MARK: - Asset Images
    struct Images {
        static let appLogo = "applogo"
        
    }

    // MARK: - Colors
    struct Colors {
        
        static let white = Color.white
        static let gray = Color.gray
        static let green = Color.green
        static let purple = Color.purple
        static let blue = Color.blue
        static let red = Color.red
        static let orange = Color.orange 
        static let yellow = Color.yellow
    }

    // MARK: - Button Titles
    struct ButtonTitles {
        static let refresh = "Refresh"
        static let retry = "Try Again"
    }

    // MARK: - Messages
    struct Messages {
        static let loadingVehicles = "Loading vehicles..."
        static let loadingVehicleDetails = "Loading vehicle details..."
        static let unableToLoadVehicle = "Unable to Load Vehicle"
        static let vehicleNotFound = "Vehicle Not Found"
        static let networkError = "We couldn't fetch the vehicle details. Please check your internet connection and try again."
        static let somethingWentWrong = "Something went wrong. Please try again."
        static let noVehicles = "No vehicles found."
        
        static let unableToLoadVehiclelist = "Unable to Load Vehicles"
        static let allVehiclesLoaded = "You're All Caught Up!"
        static let noMoreVehicles = "You've reached the end of the vehicle list."
        
        static let nointernetconnection = "No Internet Connectivity"
        static let checkinternetconnection = "Please check your internet connection\nand try again."
        static let waintingForInternet = "Waiting for internet connection..."
       
    }

    // MARK: - Default Values
    struct Defaults {
        static let unavailable = "NA"
        static let batteryPercentage = 0
        static let range = 0
        static let speed = 0
        static let odometer = 0
    }


   
}

