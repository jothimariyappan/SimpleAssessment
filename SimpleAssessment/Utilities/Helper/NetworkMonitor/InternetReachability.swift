//
//  InternetReachability.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//



import SystemConfiguration
import Network
import SwiftUI
import Combine


class InternetReachability {
    
    static let sharedInstance = InternetReachability()
    
    // MARK : INTERNET AVAILABLITY Method
    
    func isInternetAvailable() -> Bool {
        var zeroAddress = sockaddr_in()
        zeroAddress.sin_len = UInt8(MemoryLayout.size(ofValue: zeroAddress))
        zeroAddress.sin_family = sa_family_t(AF_INET)
        let defaultRouteReachability = withUnsafePointer(to: &zeroAddress) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {zeroSockAddress in
                SCNetworkReachabilityCreateWithAddress(nil, zeroSockAddress)
            }
        }
        var flags = SCNetworkReachabilityFlags()
        if !SCNetworkReachabilityGetFlags(defaultRouteReachability!, &flags) {
            return false
        }
        let isReachable = (flags.rawValue & UInt32(kSCNetworkFlagsReachable)) != 0
        let needsConnection = (flags.rawValue & UInt32(kSCNetworkFlagsConnectionRequired)) != 0
        return (isReachable && !needsConnection)
    }
    
}

extension EnvironmentValues {
    @Entry var isNetworkconnected : Bool?
    @Entry var connectionType : NWInterface.InterfaceType?
}

class NetworkMonitor : ObservableObject {
    static let shared = NetworkMonitor()
    @Published var isConnected : Bool?
    @Published var connectionType : NWInterface.InterfaceType?
    
    // Monitor Properties
    private var queue = DispatchQueue(label: "Monitor")
    private var monitor = NWPathMonitor()
   
    
    init() {
        self.startMonitoring()
    }
    
    
    func startMonitoring() {
        monitor.pathUpdateHandler = { path in
            DispatchQueue.main.async {
                self.isConnected = path.status == .satisfied
                
                let types : [ NWInterface.InterfaceType] = [.wifi,.cellular,.wiredEthernet,.loopback]
                if let type = types.first(where: { path.usesInterfaceType($0) }){
                    
                    self.connectionType = type
                }else{
                    self.connectionType = nil
                }
            }
            
        }
        monitor.start(queue: queue)
    }
}





