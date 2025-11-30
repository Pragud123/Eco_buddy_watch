//
//  EcoBuddyWatchApp.swift
//  EcoBuddyWatch
//
//  Apple Watch companion app for EcoBuddy
//

import SwiftUI

@main
struct EcoBuddyWatchApp: App {
    @StateObject private var authManager = AuthManager()
    
    init() {
        // Initialize Firebase
        FirebaseManager.shared.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authManager)
        }
    }
}

