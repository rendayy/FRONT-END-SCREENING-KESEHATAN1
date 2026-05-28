# Frontend - Sistem Screening Kesehatan Mental

Frontend Flutter untuk aplikasi **Sistem Screening Kesehatan Mental Berbasis Kuesioner dengan Rekomendasi Layanan Kesehatan Menggunakan Location-Based Service**.

## 📁 Struktur Folder

```
lib/
├── core/                           # Core layer (Services, Constants)
│   ├── constants/
│   │   └── api_constants.dart     # API endpoint constants
│   └── services/
│       └── api_service.dart       # HTTP client & API communication
│
├── features/                       # Feature modules
│   ├── auth/                       # Authentication feature
│   │   ├── providers/
│   │   │   └── auth_provider.dart
│   │   └── screens/
│   │       ├── login_screen.dart
│   │       └── register_screen.dart
│   │
│   ├── home/                       # Home/Dashboard feature
│   │   └── screens/
│   │       └── home_screen.dart
│   │
│   ├── questionnaire/              # Questionnaire feature
│   │   ├── providers/
│   │   │   └── questionnaire_provider.dart
│   │   └── screens/
│   │       ├── questionnaire_list_screen.dart
│   │       └── questionnaire_detail_screen.dart
│   │
│   ├── responses/                  # Response management feature
│   │   ├── providers/
│   │   │   └── response_provider.dart
│   │   └── screens/
│   │       ├── responses_history_screen.dart
│   │       └── response_detail_screen.dart
│   │
│   ├── recommendations/            # Recommendations feature
│   │   ├── providers/
│   │   │   └── recommendation_provider.dart
│   │   └── screens/
│   │       └── recommendations_screen.dart
│   │
│   ├── map/                        # Map & Location feature
│   │   └── providers/
│   │       └── location_provider.dart
│   │
│   └── profile/                    # User profile feature
│       └── screens/
│           └── profile_screen.dart
│
├── widgets/                        # Reusable widgets
│   └── common_widgets.dart
│
├── config.dart                     # App configuration
├── main.dart                       # App entry point
└── router.dart                     # Navigation routing
```

## 🚀 Setup & Installation

### Prerequisites
- Flutter SDK (>=3.10.4)
- Dart SDK (>=3.10.4)

### Installation Steps

1. **Clone repository**
   ```bash
   git clone <repository-url>
   cd screening_kesehatan_android
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Update API Base URL**
   Edit `lib/config.dart` atau `lib/core/constants/api_constants.dart`:
   ```dart
   static const String baseUrl = 'http://your-backend-url:5000';
   ```

4. **Run application**
   ```bash
   # Development
   flutter run -d <device-id>
   
   # Release
   flutter build apk --release  # Android
   flutter build ios --release  # iOS
   ```

## 📦 Dependencies

```yaml
http: ^1.1.0              # HTTP client
provider: ^6.0.0          # State management
shared_preferences: ^2.2.0 # Local storage
flutter_map: ^6.0.0       # Map display (Leaflet-like)
latlong2: ^0.9.0          # Coordinates handling
geolocator: ^10.0.0       # GPS location access
intl: ^0.19.0             # Internationalization
```

## 🔐 Authentication Flow

1. **Register** → `POST /auth/register`
   - Email, Password, Name
   - Token disimpan di SharedPreferences

2. **Login** → `POST /auth/login`
   - Email, Password
   - Token disimpan otomatis

3. **Get Current User** → `GET /auth/me`
   - Requires auth token

4. **Logout** → `POST /auth/logout`
   - Requires auth token

## 📋 Fitur Utama

### 1. Authentication
- Login dengan email & password
- Register akun baru
- Auto-logout jika token expired
- Token disimpan di local storage

### 2. Kuesioner (Questionnaires)
- Lihat daftar kuesioner
- Isi kuesioner dengan berbagai tipe pertanyaan:
  - Multiple choice
  - Text
  - Scale (1-10)
- Submit respons

### 3. Rekomendasi (Recommendations)
- Lihat rekomendasi berdasarkan level risiko
- Filter rekomendasi per risk level
- Peta interaktif layanan kesehatan nearby
- Info lengkap penyedia layanan

### 4. Riwayat Respons
- Lihat semua respons yang sudah disubmit
- Detail respons termasuk jawaban
- Link ke rekomendasi untuk respons tertentu

### 5. Peta & Lokasi
- Tampil peta dengan lokasi pengguna
- Marker untuk penyedia layanan kesehatan
- Bottom sheet info penyedia
- Powered by OpenStreetMap/Leaflet

### 6. Profil User
- Lihat info pengguna
- Logout dari app

## 🔄 State Management (Provider)

### AuthProvider
```dart
// Login
await context.read<AuthProvider>().login(
  email: 'user@example.com',
  password: 'password123',
);

// Get current user
final user = context.read<AuthProvider>().currentUser;

// Logout
await context.read<AuthProvider>().logout();
```

### QuestionnaireProvider
```dart
// Get questionnaires
await context.read<QuestionnaireProvider>().getQuestionnaires();

// Get single questionnaire
await context.read<QuestionnaireProvider>().getQuestionnaireDetail(id);
```

### ResponseProvider
```dart
// Set answer for question
context.read<ResponseProvider>().setAnswer(questionId, answer);

// Submit response
final success = await context.read<ResponseProvider>().submitResponse(questionnaireId);

// Get response history
await context.read<ResponseProvider>().getResponses();
```

### RecommendationProvider
```dart
// Get recommendations
await context.read<RecommendationProvider>().getRecommendations(
  riskLevel: 'high',
  userId: 1,
);

// Get nearby services
await context.read<RecommendationProvider>().getOverpassRecommendations(
  latitude: -6.2088,
  longitude: 106.8456,
  radius: 5000,
);
```

## 🗺️ Map Implementation

Map menggunakan **flutter_map** dengan OpenStreetMap:

```dart
FlutterMap(
  mapController: _mapController,
  options: MapOptions(
    center: LatLng(latitude, longitude),
    zoom: 13,
  ),
  children: [
    TileLayer(
      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
    ),
    MarkerLayer(markers: [...]),
  ],
);
```

## 🔌 API Integration

Semua HTTP calls melalui `ApiService`:

```dart
// GET request
final response = await apiService.get('/endpoint', requireAuth: true);

// POST request  
final response = await apiService.post('/endpoint', 
  {'data': 'value'}, 
  requireAuth: true
);

// PATCH request
final response = await apiService.patch('/endpoint', 
  {'data': 'value'},
  requireAuth: true
);

// DELETE request
final response = await apiService.delete('/endpoint', requireAuth: true);

// Handle response
if (response.success) {
  final data = response.data;
} else {
  final error = response.message;
}
```

## 📱 Permission (Android)

Edit `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.INTERNET" />
```

## 🎨 Theme Customization

Edit di `main.dart`:

```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.blue,  // Ubah warna primary
  brightness: Brightness.light,
),
```

## 📝 Logging

Enable debug logging di `config.dart`:

```dart
static const bool enableDebugLogging = true;
```

## 🐛 Troubleshooting

### API Connection Error
- Pastikan backend server berjalan
- Cek base URL di `api_constants.dart`
- Cek firewall & network connection

### Location Permission Denied
- Izinkan akses lokasi di settings device
- Cek AndroidManifest.xml permissions

### Map Not Showing
- Cek internet connection
- Pastikan flutter_map dependencies sudah ter-install
- Restart app

## 📚 Dokumentasi Backend

Referensi API endpoints tersedia di backend repository dengan detail parameter dan response format.

## 💡 Tips Pengembangan

1. **Add Screen Baru**: Copy template dari screen existing, update imports
2. **Add Provider Baru**: Extend ChangeNotifier, tambah ke MultiProvider di main.dart
3. **API Error Handling**: Gunakan try-catch di provider, tampilkan errorMessage
4. **Form Validation**: Gunakan FormState.validate() sebelum submit
5. **Loading State**: Gunakan consumer.isLoading untuk show loading widget

## 📄 License

MIT License

---

**Happy Coding! 🚀**
