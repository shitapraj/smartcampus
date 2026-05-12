# Google Maps API Setup Guide

This guide will help you fix the white map screen issue by properly configuring Google Maps API.

## Step 1: Get Google Maps API Key

### 1.1 Go to Google Cloud Console
- Visit [Google Cloud Console](https://console.cloud.google.com/)
- Sign in with your Google account

### 1.2 Create or Select Project
- Click on the project dropdown at the top
- Click "New Project" or select an existing project
- Give your project a name (e.g., "Smart Campus Map")
- Click "Create"

### 1.3 Enable Required APIs
- In the left sidebar, click "APIs & Services" > "Library"
- Search for and enable these APIs:
  - **Maps SDK for Android**
  - **Maps SDK for iOS** (if developing for iOS)
  - **Places API** (optional, for enhanced features)

### 1.4 Create API Key
- Go to "APIs & Services" > "Credentials"
- Click "Create Credentials" > "API Key"
- Copy the generated API key

### 1.5 Restrict API Key (Recommended)
- Click on the created API key
- Under "Application restrictions", select "Android apps"
- Add your app's package name: `com.example.smartcampusmap`
- Under "API restrictions", select "Restrict key"
- Select the APIs you enabled (Maps SDK for Android, etc.)
- Click "Save"

## Step 2: Configure the API Key

### 2.1 Android Configuration
1. Open `android/app/src/main/AndroidManifest.xml`
2. Find this line:
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_GOOGLE_MAPS_API_KEY_HERE"/>
   ```
3. Replace `YOUR_GOOGLE_MAPS_API_KEY_HERE` with your actual API key

### 2.2 iOS Configuration (if needed)
1. Open `ios/Runner/AppDelegate.swift`
2. Add this line after the imports:
   ```swift
   GMSServices.provideAPIKey("YOUR_ACTUAL_API_KEY_HERE")
   ```

## Step 3: Test the Configuration

### 3.1 Clean and Rebuild
```bash
flutter clean
flutter pub get
flutter run
```

### 3.2 Verify Map Loading
1. Open the app
2. Navigate to "Campus Map"
3. The map should now load properly instead of showing a white screen

## Troubleshooting

### White Screen Still Appears
1. **Check API Key**: Ensure the API key is correct and not restricted too much
2. **Check Internet**: Make sure the device has internet connection
3. **Check Permissions**: Ensure location permissions are granted
4. **Check Logs**: Look for error messages in the console

### Common Error Messages
- `"This API project is not authorized"`: Enable the Maps SDK APIs
- `"API key not valid"`: Check if the API key is correct
- `"Quota exceeded"`: The API key has reached its usage limit

### Debug Steps
1. Check the Flutter console for error messages
2. Verify the API key in AndroidManifest.xml
3. Test with a simple Google Maps example
4. Check Google Cloud Console for API usage and errors

## Security Best Practices

1. **Restrict API Key**: Always restrict your API key to your app's package name
2. **Monitor Usage**: Regularly check API usage in Google Cloud Console
3. **Set Budget Alerts**: Configure billing alerts to avoid unexpected charges
4. **Use Different Keys**: Use separate API keys for development and production

## Cost Information

- Google Maps API has a generous free tier
- You get $200 worth of free usage per month
- This is typically more than enough for development and small apps
- Monitor usage in Google Cloud Console

## Support

If you're still experiencing issues:
1. Check the [Google Maps Flutter plugin documentation](https://pub.dev/packages/google_maps_flutter)
2. Review the [Google Maps API documentation](https://developers.google.com/maps/documentation/android-sdk/overview)
3. Check Flutter and Google Maps plugin GitHub issues 