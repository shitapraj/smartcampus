# smartcampus
BSC.CS project
README.md
# Smart Campus Map

A Flutter application for AI-powered campus navigation and object detection.

## Features

- Smart camera with object detection
- Interactive campus map with navigation
- QR code scanning for quick navigation
- Floor-based navigation system
- Firebase integration for data management

## Getting Started

### Prerequisites

- Flutter SDK (3.7.2 or higher)
- Android Studio / VS Code
- Android SDK
- Google Maps API Key

### Installation

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Configure Google Maps API Key (see below)
4. Run the application

## Fixing White Map Screen Issue

If you're experiencing a white screen on the map page, follow these steps:

### 1. Get a Google Maps API Key

1. Go to the [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select an existing one
3. Enable the following APIs:
   - Maps SDK for Android
   - Maps SDK for iOS
   - Places API (optional, for enhanced features)
4. Create credentials (API Key)
5. Restrict the API key to your app's package name for security

### 2. Configure the API Key

Replace the placeholder in `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_ACTUAL_API_KEY_HERE"/>
```

### 3. For iOS (if developing for iOS)

Add the API key to `ios/Runner/AppDelegate.swift`:

```swift
import UIKit
import Flutter
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GMSServices.provideAPIKey("YOUR_ACTUAL_API_KEY_HERE")
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

### 4. Common Issues and Solutions

- **White screen**: Usually indicates an invalid or missing API key
- **Map not loading**: Check internet connection and API key restrictions
- **Location not working**: Ensure location permissions are granted
- **Build errors**: Make sure all dependencies are properly installed

### 5. Testing the Map

After configuring the API key:
1. Clean the project: `flutter clean`
2. Get dependencies: `flutter pub get`
3. Run the app: `flutter run`
4. Navigate to the "Campus Map" section

## Project Structure

```
lib/
├── config/          # Configuration files
├── database/        # Database helpers
├── models/          # Data models
├── pages/           # UI pages
├── services/        # Business logic services
├── utils/           # Utility functions
└── main.dart        # App entry point
```

## Dependencies

- `google_maps_flutter`: For map functionality
- `geolocator`: For location services
- `camera`: For camera access
- `qr_code_scanner`: For QR code scanning
- `firebase_core`: For Firebase integration
- `onnxruntime`: For AI model inference

## Troubleshooting

### Android SDK Issues
If you encounter Android SDK issues:
1. Open Android Studio
2. Go to SDK Manager
3. Install missing SDK platforms
4. Update build tools

### Permission Issues
Ensure the following permissions are granted:
- Camera access
- Location access
- Internet access

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is licensed under the MIT License.
