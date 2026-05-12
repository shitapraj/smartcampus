# Fix White Map Issue - Smart Campus Map

## Problem
The map is showing as white/blank instead of displaying the Google Maps content.

## Root Causes & Solutions

### 1. Google Maps API Key Issues

**Most Common Cause**: Invalid or restricted API key

**Solution**:
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable the following APIs:
   - Maps SDK for Android
   - Maps SDK for iOS
   - Places API
   - Directions API
4. Create credentials (API Key)
5. Restrict the API key to:
   - Android apps: Add your app's package name and SHA-1 fingerprint
   - iOS apps: Add your app's bundle identifier

**Update the API Key**:
Replace the current API key in `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_NEW_API_KEY_HERE"/>
```

### 2. Network Connectivity

**Check**:
- Ensure device has internet connection
- Check if Google Maps loads in browser
- Verify no firewall blocking Google services

### 3. App Permissions

**Ensure these permissions are granted**:
- Location permissions
- Internet access
- Network state access

### 4. Debug Steps

1. **Check Console Logs**:
   Run the app and check for error messages in the console:
   ```bash
   flutter run --debug
   ```

2. **Test API Key**:
   Add this test code to verify API key works:
   ```dart
   // In map_page.dart, add this debug method
   void _testApiKey() {
     debugPrint('Testing Google Maps API key...');
     // The map should load if API key is valid
   }
   ```

3. **Verify GeoJSON Data**:
   Check if `assets/map.geojson` is properly loaded:
   ```dart
   // In GeoJsonService, add debug logging
   debugPrint('Loading GeoJSON data...');
   ```

### 5. Alternative Solutions

**If API key issues persist**:

1. **Use a different API key**:
   - Create a new project in Google Cloud Console
   - Generate a fresh API key with proper restrictions

2. **Test with minimal map**:
   ```dart
   GoogleMap(
     initialCameraPosition: CameraPosition(
       target: LatLng(17.06710980627551, 73.62341187790639),
       zoom: 15,
     ),
     onMapCreated: (controller) {
       debugPrint('Map created successfully');
     },
   )
   ```

3. **Check API quotas**:
   - Ensure you haven't exceeded daily API limits
   - Check billing status in Google Cloud Console

### 6. Common Error Messages

- **"Maps API key not found"**: API key not properly configured
- **"This API project is not authorized"**: API not enabled in Google Cloud Console
- **"Quota exceeded"**: API usage limits reached
- **"Network error"**: Connectivity issues

### 7. Testing Checklist

- [ ] API key is valid and not restricted
- [ ] Required APIs are enabled in Google Cloud Console
- [ ] App has internet permission
- [ ] Device has internet connection
- [ ] No firewall blocking Google services
- [ ] API quotas not exceeded
- [ ] App package name matches API key restrictions

### 8. Emergency Fallback

If Google Maps continues to fail, consider:
1. Using a different mapping service (OpenStreetMap, Mapbox)
2. Implementing a static map image
3. Creating a custom map overlay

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

## Support

If the issue persists after trying all solutions:
1. Check Google Cloud Console for API errors
2. Verify API key restrictions match your app
3. Test with a simple Google Maps example
4. Consider regenerating the API key 