# ✅ Setup Checklist - Sistem Screening Kesehatan Mental Frontend

Panduan lengkap untuk mengsetup dan menjalankan aplikasi frontend Flutter.

---

## 📋 Pre-Development Checklist

### ✓ System Requirements
- [ ] Flutter SDK installed (v3.10.4+)
- [ ] Dart SDK installed (v3.10.4+)
- [ ] Android SDK/Emulator configured (for Android development)
- [ ] iOS SDK configured (for iOS development)
- [ ] Code editor/IDE installed (VS Code or Android Studio)

### ✓ Verify Installation
```bash
flutter --version
dart --version
flutter doctor
```

---

## 📦 Step 1: Install Dependencies

### [ ] Step 1.1: Get Flutter Packages
```bash
cd screening_kesehatan_android
flutter pub get
```

### [ ] Step 1.2: Verify Installation
```bash
flutter pub list
```

**Expected output:** All dependencies listed (http, provider, flutter_map, etc.)

---

## ⚙️ Step 2: Configuration

### [ ] Step 2.1: Update Backend URL

File: `lib/core/constants/api_constants.dart`

```dart
// Line 4 - Update this:
static const String baseUrl = 'http://your-backend-url:5000';
```

**Options:**
- Local: `http://localhost:5000`
- IP Address: `http://192.168.1.100:5000`
- Domain: `https://api.example.com`
- Cloud: `https://your-cloud-server.com`

### [ ] Step 2.2: Verify Config
```bash
grep -n "baseUrl" lib/core/constants/api_constants.dart
```

---

## 📱 Step 3: Android Setup

### [ ] Step 3.1: Check Android Configuration
```bash
ls -la android/app/src/main/AndroidManifest.xml
```

### [ ] Step 3.2: Add Permissions
File: `android/app/src/main/AndroidManifest.xml`

Ensure these permissions exist:
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### [ ] Step 3.3: List Available Emulators
```bash
flutter emulators
```

### [ ] Step 3.4: Launch Emulator (if available)
```bash
flutter emulators launch <emulator_id>
```

---

## 🍎 Step 4: iOS Setup

### [ ] Step 4.1: Check iOS Configuration
```bash
ls -la ios/Runner/Info.plist
```

### [ ] Step 4.2: Add Location Permission
File: `ios/Runner/Info.plist`

Add these keys:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Aplikasi membutuhkan akses lokasi untuk menemukan layanan kesehatan terdekat</string>

<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>Aplikasi membutuhkan akses lokasi untuk menemukan layanan kesehatan terdekat</string>
```

---

## 🧪 Step 5: Testing Prep

### [ ] Step 5.1: Start Backend Server
```bash
# From backend directory
python app.py
# or
python -m flask run
```

**Verify:** Backend running on `http://localhost:5000`

### [ ] Step 5.2: Check Backend Health
```bash
curl http://localhost:5000/health
```

**Expected:** `{"status": "ok"}` or similar

---

## 🚀 Step 6: Run Application

### Option A: Run on Android Emulator
```bash
flutter run -d android
```

### Option B: Run on Physical Android Device
```bash
# Connect device via USB
flutter devices
flutter run -d <device-id>
```

### Option C: Run on iOS Simulator
```bash
# Start simulator first
open -a Simulator
flutter run -d ios
```

### Option D: Run on Web Browser
```bash
flutter run -d chrome
```

---

## ✔️ Step 7: Smoke Test

After app launches, perform these tests:

### [ ] 7.1: Check Splash Screen
- App launches
- Shows app icon & name
- No errors in console

### [ ] 7.2: Test Login Screen
```
Expected:
- Email field
- Password field
- "Masuk" button
- "Daftar di sini" link
```

### [ ] 7.3: Test Backend Connection
```
1. Open backend logs
2. Try to login with test account
3. Check if API request appears in logs
```

### [ ] 7.4: Register New User
```
1. Click "Daftar di sini"
2. Fill in: Name, Email, Password, Confirm Password
3. Click "Daftar"
4. Verify success message
5. Auto-redirect to login
```

### [ ] 7.5: Login with New Account
```
1. Fill email & password
2. Click "Masuk"
3. Should redirect to HomeScreen
```

### [ ] 7.6: Test Home Dashboard
```
Expected:
- Welcome message with user name
- 4 menu cards (Kuesioner, Rekomendasi, Riwayat, Profil)
- Drawer menu
```

### [ ] 7.7: Test Questionnaire Feature
```
1. Tap "Kuesioner" card
2. See list of questionnaires
3. Tap a questionnaire
4. See questions
5. Fill answers
6. Tap "Kirim Respons"
7. Should get success message
```

### [ ] 7.8: Test Recommendations
```
1. After submitting response, see recommendations screen
2. Tab 1: Should show recommendations list
3. Tab 2: Should show map with markers
4. Tap marker → see provider info
```

### [ ] 7.9: Test Response History
```
1. From home, go to "Riwayat Respons"
2. Should see submitted responses
3. Tap response → see details
```

### [ ] 7.10: Test Profile
```
1. From home, go to "Profil"
2. See user information
3. Test logout
4. Should redirect to login
```

---

## 🐛 Step 8: Troubleshooting

### Error: "Connected to the internet, but no backend"

**Solution:**
```
1. Check backend is running: ps aux | grep python
2. Check port: sudo lsof -i :5000
3. Verify URL in api_constants.dart
4. Restart backend if needed
```

### Error: "Permission denied" (Android)

**Solution:**
```bash
flutter run --no-verify-import-indexes
```

Or manually grant permissions in app:
```
Settings → App → Permissions → Location → Allow
```

### Error: "Map not showing"

**Solution:**
```bash
1. Check internet connection
2. flutter clean
3. flutter pub get
4. flutter run
```

### Error: "Null pointer exception"

**Solution:**
```bash
1. Check backend token response includes 'token' field
2. Verify login response format matches expected structure
3. Check api_constants.dart endpoints are correct
```

### Error: "Hot reload failed"

**Solution:**
```bash
1. Stop app: Ctrl+C
2. Run: flutter clean
3. Rerun: flutter run
```

---

## 📊 Step 9: Performance Check

### [ ] 9.1: Monitor App Performance
```bash
flutter run --profile
```

### [ ] 9.2: Check Memory Usage
- Open Android Studio Monitor
- Check Memory allocation
- Should be < 100MB idle

### [ ] 9.3: Test API Response Time
- Open browser DevTools (web)
- Check network tab
- API responses < 2s

---

## 🎨 Step 10: Customization

### [ ] 10.1: Change App Theme Color
File: `lib/main.dart`

```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.blue,  // Change this
)
```

### [ ] 10.2: Change App Name
File: `lib/config.dart`

```dart
static const String appName = 'Your App Name';
```

### [ ] 10.3: Add Custom Icons
```bash
1. Create assets/images/ folder
2. Add icon files
3. Update pubspec.yaml:
   assets:
     - assets/images/
```

---

## 📈 Step 11: Build for Release

### [ ] 11.1: Build Android APK
```bash
flutter build apk --release
```

**Output:** `build/app/outputs/flutter-apk/app-release.apk`

### [ ] 11.2: Build Android App Bundle
```bash
flutter build appbundle --release
```

**Output:** `build/app/outputs/bundle/release/app-release.aab`

### [ ] 11.3: Build iOS
```bash
flutter build ios --release
```

---

## 📝 Step 12: Documentation

### [ ] 12.1: Review Documentation
- [ ] FRONTEND_README.md
- [ ] QUICK_START.md
- [ ] FILE_STRUCTURE.md
- [ ] PROJECT_SUMMARY.md

### [ ] 12.2: Update Version
File: `pubspec.yaml`

```yaml
version: 1.0.0+1  # Update as needed
```

---

## 🔄 Step 13: Post-Development

### [ ] 13.1: Clean Build
```bash
flutter clean
flutter pub get
flutter build apk --release
```

### [ ] 13.2: Test on Multiple Devices
- [ ] Android emulator
- [ ] Physical Android phone
- [ ] iOS simulator (if available)
- [ ] iOS physical device (if available)

### [ ] 13.3: Backup Code
```bash
git add .
git commit -m "Complete frontend implementation"
git push origin main
```

---

## ✨ Step 14: Final Verification

### Before Deployment Checklist

- [ ] Backend URL configured correctly
- [ ] All API endpoints responding
- [ ] Login/Register working
- [ ] Questionnaire submission working
- [ ] Recommendations display working
- [ ] Map displaying correctly
- [ ] No console errors
- [ ] No memory leaks
- [ ] App performs smoothly
- [ ] All screens tested
- [ ] Permissions granted
- [ ] Build generates successfully

---

## 🎯 Common Commands

```bash
# Run app
flutter run

# Debug mode with specific device
flutter run -d android

# Profile mode
flutter run --profile

# Release mode
flutter run --release

# Build only
flutter build apk

# Clean everything
flutter clean

# Get all dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Analyze code
flutter analyze

# Format code
flutter format lib/

# Run tests
flutter test
```

---

## 📞 Support Resources

1. **Flutter Documentation** → https://flutter.dev/docs
2. **Provider Package** → https://pub.dev/packages/provider
3. **HTTP Package** → https://pub.dev/packages/http
4. **Flutter Map** → https://github.com/fleaflet/flutter_map

---

## 🎉 Success Criteria

✅ App installed and runs
✅ Backend connection established
✅ Login working
✅ Questionnaire submission working
✅ Recommendations displayed
✅ Map shows correctly
✅ All features accessible
✅ No critical errors
✅ Performance acceptable
✅ Ready for deployment

---

**Selamat! Frontend sudah siap! 🚀**

Date: May 15, 2026
Version: 1.0.0
Status: Ready for Testing
