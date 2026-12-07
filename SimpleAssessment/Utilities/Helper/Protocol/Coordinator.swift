//
//  CoordinatorSwiftUI.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//

import Combine
import SwiftUI


protocol Coordinator: ObservableObject {
    associatedtype Route: Hashable
    associatedtype Modal: Identifiable & Hashable
    // Tracks navigation stack
    var path: NavigationPath { get set }
    
    var presentedModal: Modal? { get set }

    // Push a new route onto the stack
    func push(_ route: Route)
    // Pop 'count' number of views from the stack
    func pop(_ count: Int)
    // Clear navigation stack back to root
    func popToRoot()
    
    // Present a modal view (could be customized with enum/case if needed)
    func presentModal(_ modal: Modal)
    // Dismiss the currently presented modal view
    func dismissModal()
}
