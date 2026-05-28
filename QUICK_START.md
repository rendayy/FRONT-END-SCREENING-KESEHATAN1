# 🚀 Quick Start Guide

## 1. Setup Backend URL

Edit `lib/core/constants/api_constants.dart` (baris 4):

```dart
static const String baseUrl = 'http://your-backend-url:5000';
// Contoh untuk development lokal:
// static const String baseUrl = 'http://localhost:5000';
// Contoh untuk IP address:
// static const String baseUrl = 'http://192.168.1.100:5000';
```

## 2. Install Dependencies

```bash
cd screening_kesehatan_android
flutter pub get
```

## 3. Run Application

### Android
```bash
flutter run -d android
```

### iOS
```bash
flutter run -d ios
```

### Web
```bash
flutter run -d chrome
```

## 4. Build for Release

### Android APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS
```bash
flutter build ios --release
```

## 5. Testing Workflows

### Test Login
1. Buka aplikasi
2. Klik "Daftar di sini" atau gunakan akun existing
3. Isi email & password
4. Klik "Masuk"

### Test Questionnaire
1. Dari Home, klik "Kuesioner"
2. Pilih kuesioner dari daftar
3. Isi jawaban semua pertanyaan
4. Klik "Kirim Respons"

### Test Recommendations & Map
1. Setelah kirim respons, akan redirect ke halaman rekomendasi
2. Tab "Rekomendasi" → lihat rekomendasi layanan
3. Tab "Peta Layanan" → lihat peta dengan lokasi layanan terdekat
4. Klik marker untuk info penyedia

### Test Profile
1. Buka drawer (hamburger menu)
2. Klik "Profil"
3. Lihat info pengguna

## ✅ Checklist Sebelum Deploy

- [ ] Update backend URL di `api_constants.dart`
- [ ] Test semua endpoint API
- [ ] Update version di `pubspec.yaml`
- [ ] Test di physical device atau emulator
- [ ] Test location permission
- [ ] Test offline scenario
- [ ] Add app icon & splash screen
- [ ] Configure app signing untuk Android
- [ ] Add privacy policy

## 📍 Android Permissions

File: `android/app/src/main/AndroidManifest.xml`

Pastikan sudah ada:
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

## 🔍 Debugging

### Enable Debug Logging
Edit `lib/config.dart`:
```dart
static const bool enableDebugLogging = true;
```

### View Logs
```bash
flutter logs
```

### Test Specific Feature
Buka `lib/main.dart` dan ubah `initialRoute`:
```dart
onGenerateRoute: AppRouter.generateRoute,
home: Consumer<AuthProvider>(
  builder: (context, authProvider, _) {
    // Langsung ke halaman tertentu untuk testing
    return QuestionnaireListScreen();
  },
),
```

## 🐛 Common Issues & Solutions

### API Connection Failed
```
Solusi:
1. Cek backend server berjalan
2. Cek URL di api_constants.dart
3. Cek firewall/network
4. Cek CORS settings di backend
```

### Location Permission Denied
```
Solusi:
1. Ijinkan di Android/iOS settings
2. Restart aplikasi
3. Cek AndroidManifest.xml
```

### Map Not Showing
```
Solusi:
1. Cek internet connection
2. flutter pub get
3. Bersihkan cache: flutter clean
4. Rebuild: flutter run
```

### Token Expired
```
Solusi:
Aplikasi akan auto-logout jika token expired
User diminta login kembali
```

## 📱 Device Testing

### Android Emulator
```bash
flutter emulators
flutter emulators launch <emulator-id>
flutter run
```

### iOS Simulator
```bash
open -a Simulator
flutter run
```

### Physical Device
```bash
flutter devices
flutter run -d <device-id>
```

## 📊 Project Statistics

- **Total Files**: 20+
- **Lines of Code**: 3000+
- **Screens**: 8
- **Providers**: 5
- **API Endpoints**: 40+

## 🎯 Feature Priority

**MVP (Harus Ada):**
- [x] Auth (login/register)
- [x] Questionnaire
- [x] Response submission
- [x] Recommendations
- [x] Map with locations

**Nice to Have:**
- [ ] Offline sync
- [ ] Push notifications
- [ ] Advanced filters
- [ ] Export/print results
- [ ] Multi-language support

## 📚 Resources

- [Flutter Docs](https://flutter.dev/docs)
- [Provider Package](https://pub.dev/packages/provider)
- [Flutter Map](https://github.com/fleaflet/flutter_map)
- [HTTP Package](https://pub.dev/packages/http)

---

**Siap untuk production? Jangan lupa test di real device! 🎉**
