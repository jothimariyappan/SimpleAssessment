//
//  Logger.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import OSLog
typealias OSLogger = os.Logger
public struct Logger {
    
    // MARK: - Log Levels
    public enum Level: String {
        case debug   = "🟢🟢🟢 DEBUG"
        case error   = "🔴🔴🔴 ERROR"
        case warning = "🟡🟡🟡 WARNING"
        case info    = "🔵🔵🔵 INFO"
        case console = "🟠🟠🟠 CONSOLE"
        case Api = "📶📶📶 API"
    }
    private static let mainTag = "Friska.AI"
    private static let logQueue = DispatchQueue(label: "com.simple.logger", qos: .background, attributes: .concurrent)

    

    // MARK: - Public Methods
    
    /// Logs a debug message
    public static func debug(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        log(message, level: .debug, file: file, function: function, line: line)
    }
    
    /// Logs an error message
    public static func error(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        log(message, level: .error, file: file, function: function, line: line)
    }
    
    /// Logs a warning message
    public static func warning(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        log(message, level: .warning, file: file, function: function, line: line)
    }
    
    /// Logs an informational message
    public static func info(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        log(message, level: .info, file: file, function: function, line: line)
    }
    
    /// Logs an normal console message
    public static func console(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        log(message, level: .console, file: file, function: function, line: line)
    }
    
    /// Logs an Api request message
    public static func Api(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        log(message, level: .Api, file: "", function: "", line: line)
    }
    
    // MARK: - Private Log Method
    private static func log(_ message: String, level: Level, file: String, function: String, line: Int) {
        logQueue.async {
            let filename = (file as NSString).lastPathComponent
            let logMessage = "\(level.rawValue) | \(mainTag) | \(filename) | \(Date().formatted(date: .omitted, time: .standard)) \(function) | Line: \(line) | \(message)"
            #if DEBUG
            print(logMessage)
            #else
            #endif  
        }
    }
}
