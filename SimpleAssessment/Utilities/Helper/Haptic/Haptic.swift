//
//  Haptic.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import UIKit
import AudioToolbox

@MainActor
public class Haptic {
    public static let shared = Haptic()
    public init() {}
    
    /// Simple impact feedback (like tap or touch)
    public func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle = .medium) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.prepare()
        generator.impactOccurred()
    }
    
    /// Notification feedback (success, warning, error)
    public func notify(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(type)
    }
    
    /// Selection feedback (like picker change)
    public func selectionChanged() {
        let generator = UISelectionFeedbackGenerator()
        generator.prepare()
        generator.selectionChanged()
    }
    
    /// Vibrate (system vibration)
    public func vibrate() {
        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
    }
    
    /// premium
    /// - Parameter intensity: how to use
    /// if isExpanded {
    /// Haptic.shared.customImpact(intensity: 0.6)
    ///     } else {
    ///Haptic.shared.customImpact(intensity: 1.0)
    ///}
    public func customImpact(intensity: CGFloat) {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.prepare()
        generator.impactOccurred(intensity: intensity)
    }
}
