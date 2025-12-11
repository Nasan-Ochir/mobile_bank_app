# Quick Start Guide - How to Run the App

## Prerequisites Check ✅

Flutter is installed (version 3.13.0 detected).

## Step-by-Step Instructions

### 1. Install Dependencies (Already Done ✅)
```bash
flutter pub get
```

### 2. Check Available Devices
```bash
flutter devices
```

This will show you available emulators, simulators, or connected physical devices.

### 3. Run the App

#### Option A: Run on Any Available Device
```bash
flutter run
```

#### Option B: Run on Specific Device
```bash
# List devices first
flutter devices

# Then run on specific device
flutter run -d <device-id>
```

#### Option C: Run on Specific Platform
```bash
# For Android
flutter run -d android

# For iOS (macOS only)
flutter run -d ios

# For Web
flutter run -d chrome
```

### 4. Firebase Setup (Important!)

**⚠️ Note**: The app will run without Firebase, but authentication and data features won't work.

#### Quick Firebase Setup:

1. **Create Firebase Project**
   - Go to https://console.firebase.google.com/
   - Click "Add project"
   - Follow the setup wizard

2. **Add Android App**
   - In Firebase Console → Project Settings → Your apps
   - Click "Add app" → Select Android
   - Package name: `com.mobilebank.app`
   - Download `google-services.json`
   - Place it in: `android/app/google-services.json`

3. **Add iOS App** (if running on iOS)
   - In Firebase Console → Project Settings → Your apps
   - Click "Add app" → Select iOS
   - Bundle ID: `com.mobilebank.app`
   - Download `GoogleService-Info.plist`
   - Place it in: `ios/Runner/GoogleService-Info.plist`

4. **Enable Firebase Services**
   - Go to Authentication → Sign-in method
   - Enable "Email/Password"
   - Go to Firestore Database → Create database (start in test mode)

### 5. Run Without Firebase (For UI Testing)

The app will run and show all screens, but:
- Login won't work (will show error)
- Data won't persist
- You can still navigate through all screens to see the UI

To test UI without Firebase:
```bash
flutter run
```

## Common Commands

```bash
# Hot reload (press 'r' in terminal while app is running)
# Hot restart (press 'R' in terminal)
# Quit (press 'q' in terminal)

# Clean build
flutter clean
flutter pub get

# Check for issues
flutter doctor

# Build APK (Android)
flutter build apk

# Build iOS (macOS only)
flutter build ios
```

## Troubleshooting

### Issue: "No devices found"
**Solution**: 
- Start an Android emulator from Android Studio
- Or connect a physical device via USB
- Or use `flutter run -d chrome` for web

### Issue: Firebase errors
**Solution**: 
- Add Firebase configuration files (see step 4 above)
- Or comment out Firebase initialization in `lib/main.dart` temporarily

### Issue: Build errors
**Solution**:
```bash
flutter clean
flutter pub get
flutter run
```

### Issue: Android embedding warning
**Solution**: The app will still run, but for production, migrate to Android embedding v2 (see Flutter docs)

## Testing the App

1. **Without Firebase**: Navigate through screens to see UI
2. **With Firebase**: 
   - Create an account
   - Add income/expenses
   - Top up wallet
   - Pay bills
   - View transactions

## Next Steps

1. Set up Firebase (if you want full functionality)
2. Test all screens
3. Customize design if needed
4. Add additional features

