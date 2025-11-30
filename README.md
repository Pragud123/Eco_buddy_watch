# EcoBuddy Watch App

Apple Watch companion app for EcoBuddy - your sustainability tracking companion on your wrist.

## Features

- **Leaderboard**: View your rank and points
- **Progress**: Track your sustainability score trends
- **Profile**: View your account information

## Requirements

- Xcode 14.0+
- watchOS 9.0+
- iOS 16.0+ (for companion app)
- Firebase account (shared with main app)

## Setup

1. Open `EcoBuddyWatch.xcodeproj` in Xcode
2. Configure Firebase:
   - Add `GoogleService-Info.plist` to the WatchKit Extension target
   - Ensure Firebase is configured in your main iOS app
3. Build and run on a physical Apple Watch or simulator

## Architecture

- **WatchKit Extension**: Main watch app code
- **WatchKit App**: Watch app bundle
- Uses Firebase Firestore for data synchronization with main app

## Note

This is a companion app - scanning features are available in the main iOS app. The watch app focuses on quick access to your sustainability stats.

