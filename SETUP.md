# Setup Instructions for EcoBuddy Watch App

## Prerequisites

1. Xcode 14.0 or later
2. watchOS 9.0 or later
3. An existing iOS app with Firebase configured
4. Apple Developer account

## Step 1: Create Xcode Project

1. Open Xcode
2. Create a new project:
   - Choose "watchOS" → "App"
   - Product Name: `EcoBuddyWatch`
   - Interface: SwiftUI
   - Language: Swift
   - Include Notification Scene: No (optional)

## Step 2: Add Files to Project

Copy all files from this directory into your Xcode project:

- `EcoBuddyWatchApp.swift` → Root of WatchKit Extension
- `ContentView.swift` → Views folder
- `Models/LeaderboardEntry.swift` → Models folder
- `Services/` folder → All service files
- `Views/` folder → All view files

## Step 3: Install Dependencies

Add Firebase to your project:

1. In Xcode, go to File → Add Packages
2. Add Firebase iOS SDK:
   - URL: `https://github.com/firebase/firebase-ios-sdk`
   - Version: Latest stable
3. Select these products:
   - FirebaseAuth
   - FirebaseFirestore
   - FirebaseCore

## Step 4: Configure Firebase

1. Copy `GoogleService-Info.plist` from your main iOS app
2. Add it to the WatchKit Extension target (not the WatchKit App target)
3. Ensure the file is included in the WatchKit Extension bundle

## Step 5: Update Bundle Identifier

1. Select your project in Xcode
2. Go to the WatchKit Extension target
3. Set Bundle Identifier to: `com.example.ecoDemo.watchkitapp.watchkitextension`
4. Set WatchKit App Bundle Identifier to: `com.example.ecoDemo.watchkitapp`

## Step 6: Configure Capabilities

1. Select the WatchKit Extension target
2. Go to Signing & Capabilities
3. Ensure your Apple Developer team is selected
4. Enable "Background Modes" if needed for data refresh

## Step 7: Update Info.plist

The `Info.plist` file should reference your main app's bundle identifier in `WKCompanionAppBundleIdentifier`.

## Step 8: Build and Run

1. Connect an Apple Watch or use the simulator
2. Select the WatchKit App scheme
3. Build and run (⌘R)

## Troubleshooting

### Firebase Not Working
- Ensure `GoogleService-Info.plist` is in the WatchKit Extension target
- Check that Firebase is initialized before use
- Verify network permissions in Info.plist

### Authentication Issues
- Ensure the watch app shares the same Firebase project as the iOS app
- Check that the user is signed in on the companion iOS app

### Data Not Loading
- Verify Firestore security rules allow read access
- Check network connectivity
- Review console logs for errors

## Notes

- The watch app requires the companion iOS app to be installed
- Authentication is shared between iOS and watchOS apps
- Data syncs automatically via Firebase Firestore
- Scanning features are only available in the main iOS app

