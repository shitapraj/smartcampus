# Google Maps API Setup Guide

## 🚨 **IMPORTANT: You need a valid Google Maps API key for the map to work!**

The current API key in your app (`AIzaSyC9H-M8WQGXtCGipW3yM0b7SEMS4VWEAA0`) is likely invalid or restricted. Follow these steps to get a working API key.

## Step 1: Create Google Cloud Project

1. **Go to Google Cloud Console**
   - Visit: https://console.cloud.google.com/
   - Sign in with your Google account

2. **Create New Project**
   - Click the project dropdown at the top
   - Click "New Project"
   - Name it "Smart Campus Map"
   - Click "Create"

## Step 2: Enable Required APIs

1. **Go to APIs & Services > Library**
   - In the left sidebar, click "APIs & Services" > "Library"

2. **Enable these APIs:**
   - **Maps SDK for Android** (Required)
   - **Maps SDK for iOS** (If developing for iOS)
   - **Places API** (Optional - for enhanced features)
   - **Directions API** (Optional - for better navigation)

3. **For each API:**
   - Search for the API name
   - Click on it
   - Click "Enable"

## Step 3: Create API Key

1. **Go to Credentials**
   - In the left sidebar, click "APIs & Services" > "Credentials"

2. **Create API Key**
   - Click "Create Credentials" > "API Key"
   - Copy the generated API key (it will look like: `AIzaSy...`)

## Step 4: Restrict the API Key (Recommended)

1. **Click on your API key** to edit it

2. **Application restrictions:**
   - Select "Android apps"
   - Add your app's package name: `com.example.smartcampusmap`
   - Add your SHA-1 fingerprint (see instructions below)

3. **API restrictions:**
   - Select "Restrict key"
   - Select the APIs you enabled (Maps SDK for Android, etc.)
   - Click "Save"

## Step 5: Get SHA-1 Fingerprint

### For Debug (Development):
```bash
cd android
./gradlew signingReport
```

### For Release:
```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

## Step 6: Update Your App

1. **Replace the API key in AndroidManifest.xml:**
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_NEW_API_KEY_HERE"/>
   ```

2. **Clean and rebuild:**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

## Troubleshooting

### If map is still white/blank:

1. **Check API key restrictions:**
   - Make sure the package name matches exactly
   - Verify SHA-1 fingerprint is correct
   - Ensure APIs are enabled

2. **Check Google Cloud Console:**
   - Go to APIs & Services > Dashboard
   - Check if there are any errors
   - Monitor API usage

3. **Common errors:**
   - "This API project is not authorized" → Enable the APIs
   - "API key not valid" → Check the key spelling
   - "Quota exceeded" → Check billing status

### Test your API key:

1. **Simple test URL:**
   ```
   https://maps.googleapis.com/maps/api/staticmap?center=17.06710980627551,73.62341187790639&zoom=15&size=400x400&key=YOUR_API_KEY
   ```

2. **If this returns an image, your key works**

## Cost Information

- **Free tier**: $200/month credit
- **Typical usage**: Less than $10/month for small apps
- **Monitor usage**: Check Google Cloud Console regularly

## Quick Fix Commands

```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Check for errors
flutter doctor
flutter analyze
```

## Alternative: Use Test Key (Temporary)

If you need to test immediately, you can temporarily use a test key:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="AIzaSyB41DRUbKWJHPxaFjMAwjrWGEoZb3E3fY"/>
```

**Note**: This is a public test key and should only be used for development/testing.

## Support

If you're still having issues:
1. Check the [Google Maps Flutter documentation](https://pub.dev/packages/google_maps_flutter)
2. Review [Google Maps API documentation](https://developers.google.com/maps/documentation/android-sdk/overview)
3. Check your Google Cloud Console for error messages

## Expected Result

After setting up a valid API key, you should see:
- ✅ Google Maps loading properly (not white screen)
- ✅ Campus buildings with green highlighting
- ✅ Interactive map with zoom and pan
- ✅ Building markers and polygons
- ✅ Navigation functionality working

The Android map page will work perfectly once you have a valid API key configured! 