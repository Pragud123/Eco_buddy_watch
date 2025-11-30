//
//  FirebaseManager.swift
//  EcoBuddyWatch
//
//  Firebase configuration and setup
//

import Foundation
import FirebaseCore
import FirebaseFirestore
import FirebaseAuth

class FirebaseManager {
    static let shared = FirebaseManager()
    private let db = Firestore.firestore()
    
    private init() {}
    
    func configure() {
        // Firebase should be configured in the main iOS app
        // This is a placeholder - you'll need to add Firebase configuration
        // when setting up the project in Xcode
        if FirebaseApp.app() == nil {
            // Firebase.configure() should be called from main app
            print("⚠️ Firebase not configured. Please configure in main iOS app.")
        }
    }
    
    func getFirestore() -> Firestore {
        return db
    }
}

