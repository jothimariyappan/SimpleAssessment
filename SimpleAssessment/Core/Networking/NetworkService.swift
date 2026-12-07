//
//  NetworkService.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//



import Combine
import Alamofire
import Foundation

class NetworkService {
    
    static let shared = NetworkService()
    
    let maxRetryCount = 1
    var session = Session()
    private var isLoggingOut = false
    private init(){
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 120
        configuration.timeoutIntervalForResource = 120
        configuration.waitsForConnectivity = true
        configuration.requestCachePolicy = .reloadIgnoringLocalCacheData
        session = Session(configuration: configuration)
    }
    
    


    // MARK: - Default API Request Function
    func makeApiCall<T: Codable>( to endpoint: NetworkEndpoint,  method: HTTPMethod, param: Parameters? = nil, body: Parameters? = nil,  retryCount: Int = 0, timeout: TimeInterval = 60) -> AnyPublisher<T, AFError> {

        let apiStartTime = Date()

        let encoding: ParameterEncoding = method == .get
            ? URLEncoding.queryString
            : JSONEncoding.default

        let finalParam = method == .get ? param : body

        let headers: HTTPHeaders = [
            "Content-Type": "application/json",
            "Accept-Encoding": "gzip, deflate",
            "Idempotency-Key": UUID().uuidString
        ]

        printDebugInfo(
            header: headers,
            endpoint: endpoint,
            method: method,
            parameters: finalParam ?? ["Simple": "No Param"]
        )

    

        // MARK: - Internet Connectivity Check
        guard InternetReachability.sharedInstance.isInternetAvailable() else {
            Logger.error("No internet connection: \(endpoint.path)")

            return Fail(
                error: AFError.sessionTaskFailed(
                    error: URLError(.notConnectedToInternet)
                )
            )
            .eraseToAnyPublisher()
        }

        return session.request(
            endpoint.endPoint,
            method: method,
            parameters: finalParam,
            encoding: encoding,
            headers: headers,
            requestModifier: { request in
                request.timeoutInterval = timeout
            }
        )
        .validate()
        .publishDecodable(type: T.self)
        .tryMap { response -> T in

            let duration = apiStartTime.elapsedTime()

            Logger.Api(
                "API Response Time: \(duration)s for \(endpoint.path)"
            )

            if let request = response.request,
               let data = response.data {
                self.prettyPrintJSON(
                    data,
                    statusCode: response.response?.statusCode ?? 0,
                    to: request.url?.absoluteString ?? ""
                )
            }

            switch response.result {

            case .success(let value):
                return value

            case .failure(let error):

                if let afError = error.asAFError,
                   afError.isExplicitlyCancelledError {
                    throw error
                }

                self.logAPIError(
                    endpoint: endpoint.endPoint,
                    error: error,
                    data: response.data,
                    response: response.response
                )

                throw error
            }
        }
        .mapError { error -> AFError in

            if let afError = error as? AFError {
                return afError
            }

            return AFError.sessionTaskFailed(error: error)
        }
        .catch { error -> AnyPublisher<T, AFError> in

            // MARK: - Retry Connection Lost
            if case .sessionTaskFailed(let underlying) = error,
               let urlError = underlying as? URLError,
               urlError.code == .networkConnectionLost,
               retryCount < self.maxRetryCount {

                Logger.error(
                    "Connection lost. Retrying \(retryCount + 1)/\(self.maxRetryCount)"
                )

                return Just(())
                    .delay(
                        for: .seconds(2),
                        scheduler: DispatchQueue.global()
                    )
                    .flatMap { _ in
                        self.makeApiCall(
                            to: endpoint,
                            method: method,
                            param: param,
                            body: body,
                            retryCount: retryCount + 1,
                            timeout: timeout
                        )
                    }
                    .eraseToAnyPublisher()
            }

            // MARK: - Retry Timeout
            if case .sessionTaskFailed(let underlying) = error,
               let urlError = underlying as? URLError,
               urlError.code == .timedOut,
               retryCount < self.maxRetryCount {

                Logger.error(
                    "Request timed out. Retrying \(retryCount + 1)/\(self.maxRetryCount)"
                )

                return Just(())
                    .delay(
                        for: .seconds(2),
                        scheduler: DispatchQueue.global()
                    )
                    .flatMap { _ in
                        self.makeApiCall(
                            to: endpoint,
                            method: method,
                            param: param,
                            body: body,
                            retryCount: retryCount + 1,
                            timeout: timeout
                        )
                    }
                    .eraseToAnyPublisher()
            }

            // MARK: - Final Error
            Logger.error(
                "API failed: \(endpoint.path), error: \(error.localizedDescription)"
            )
            return Fail(error: error)
                .eraseToAnyPublisher()
        }
        .eraseToAnyPublisher()
    }

    
    private func triggerSessionExpired() {
            DispatchQueue.main.async {
                NotificationCenter.default.post(name: .sessionExpired, object: nil)
            }
        }
}


//MARK: Network Service Debug Helper Function
extension NetworkService {
    private func printDebugInfo(header: HTTPHeaders, endpoint: NetworkEndpoint, method: HTTPMethod, parameters: Parameters) {
        
        Logger.Api("""
                
                   =============================== API REQUEST INFO ======================================
                
                    ↳ Header      : \(header.description)
                
                    ↳ Endpoint    : \(endpoint.endPoint)
                    ↳ Method      : \(method.rawValue)
                    ↳ Parameters  : \(parameters)
                   ---------------------------------------------------------------------------------------
                
                """)
        
        
    }
    
    

    
   

    // ✅ Pretty Print JSON Response
    private func prettyPrintJSON(_ data: Data, statusCode: Int, to url: String) {
        do {
            // Try to parse JSON
            let jsonObject = try JSONSerialization.jsonObject(with: data, options: [])
            let jsonData = try JSONSerialization.data(withJSONObject: jsonObject, options: [.prettyPrinted])
            
            if let prettyString = String(data: jsonData, encoding: .utf8) {
                Logger.Api(
                    """
                    ============== 🌐 API Response @ Status Code: \(statusCode) ==============
                    ↳ Requested URL: \(url)
                    
                    \(prettyString)
                    
                    -------------------------------------------------------------------------
                    """
                )
            } else {
                Logger.Api("⚠️ JSON parsed but could not be converted to string.")
            }
            
        } catch {
            // If it's not JSON, print raw string
            if let rawString = String(data: data, encoding: .utf8) {
                Logger.Api(
                    """
                    ============== 🌐 API Response (Non-JSON) @ Status Code: \(statusCode) ==============
                    ↳ Requested URL: \(url)
                    
                    \(rawString)
                    
                    -------------------------------------------------------------------------
                    """
                )
            } else {
                Logger.Api("❌ Failed to decode API response into JSON or String. Error: \(error)")
            }
        }
    }
    
    
    
}






extension NetworkService {
    func logAPIError(endpoint: String, error: Error?, data: Data?, response: URLResponse?) {
        
        Logger.error("🚨 [API ERROR LOG] ")
        Logger.Api("👉 Endpoint: \(endpoint)")
        
        if let httpResponse = response as? HTTPURLResponse {
            Logger.Api("🔢 Status Code: \(httpResponse.statusCode)")
        } else {
            Logger.Api("🔢 Status Code: N/A")
        }
        
        if let error = error {
            Logger.Api("❌ Error: \(error)")
        } else {
            Logger.Api("❌ Error: nil")
        }
        
        if let data = data {
            if let jsonObject = try? JSONSerialization.jsonObject(with: data, options: []),
               let prettyData = try? JSONSerialization.data(withJSONObject: jsonObject, options: [.prettyPrinted]),
               let prettyString = String(data: prettyData, encoding: .utf8) {
                Logger.Api("📦 Response Body:\n\(prettyString)")
            } else if let bodyString = String(data: data, encoding: .utf8) {
                Logger.Api("📦 Response Body:\n\(bodyString)")
            } else {
                Logger.Api("📦 Response Body: (unreadable data)")
            }
        } else {
            Logger.Api("📦 Response Body: nil")
        }
        
        Logger.Api("⏰ Timestamp: \(Date())")
        Logger.Api("🚨 [END LOG]\n")
    }
    
}

