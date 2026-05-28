# 📁 Frontend Project File Structure

```
screening_kesehatan_android/
│
├── 📄 pubspec.yaml                    ← Dependencies configuration
├── 📄 analysis_options.yaml           ← Linter rules
├── 📄 README.md                       ← Original README
│
├── 📖 FRONTEND_README.md              ← Complete frontend documentation
├── 📖 QUICK_START.md                  ← Quick start guide
├── 📖 PROJECT_SUMMARY.md              ← This file's summary
├── 📖 FILE_STRUCTURE.md               ← (This file)
│
├── android/                           ← Android native code
├── ios/                               ← iOS native code
├── web/                               ← Web platform code
├── linux/                             ← Linux platform code
├── macos/                             ← macOS platform code
├── windows/                           ← Windows platform code
│
└── lib/                               ← 🔥 Main application code
    │
    ├── 📄 main.dart                   ← App entry point & setup
    ├── 📄 config.dart                 ← App configuration
    ├── 📄 router.dart                 ← Navigation routing
    │
    ├── 📁 core/                       ← Core functionality
    │   ├── 📁 constants/
    │   │   ├── api_constants.dart     ← API endpoint URLs
    │   │   └── app_strings.dart       ← UI strings & constants
    │   │
    │   ├── 📁 services/
    │   │   └── api_service.dart       ← HTTP client & token management
    │   │
    │   └── 📁 utils/
    │       └── app_helpers.dart       ← Utilities: logger, formatters, validators
    │
    ├── 📁 features/                   ← Feature modules (Clean Architecture)
    │   │
    │   ├── 📁 auth/                   ← Authentication feature
    │   │   ├── 📁 providers/
    │   │   │   └── auth_provider.dart ← Auth state management
    │   │   └── 📁 screens/
    │   │       ├── login_screen.dart  ← Login UI
    │   │       └── register_screen.dart ← Register UI
    │   │
    │   ├── 📁 home/                   ← Home/Dashboard feature
    │   │   └── 📁 screens/
    │   │       └── home_screen.dart   ← Dashboard UI with menu
    │   │
    │   ├── 📁 questionnaire/          ← Questionnaire feature
    │   │   ├── 📁 providers/
    │   │   │   └── questionnaire_provider.dart ← Questionnaire state
    │   │   └── 📁 screens/
    │   │       ├── questionnaire_list_screen.dart ← List view
    │   │       └── questionnaire_detail_screen.dart ← Form & submission
    │   │
    │   ├── 📁 responses/              ← Response management feature
    │   │   ├── 📁 providers/
    │   │   │   └── response_provider.dart ← Response state management
    │   │   └── 📁 screens/
    │   │       ├── responses_history_screen.dart ← History view
    │   │       └── response_detail_screen.dart ← Detail & answers
    │   │
    │   ├── 📁 recommendations/        ← Recommendations feature
    │   │   ├── 📁 providers/
    │   │   │   └── recommendation_provider.dart ← Recommendations state
    │   │   └── 📁 screens/
    │   │       └── recommendations_screen.dart ← Recommendations + map tab
    │   │
    │   ├── 📁 map/                    ← Map & Location feature
    │   │   └── 📁 providers/
    │   │       └── location_provider.dart ← Location state management
    │   │
    │   └── 📁 profile/                ← User profile feature
    │       └── 📁 screens/
    │           └── profile_screen.dart ← Profile UI
    │
    └── 📁 widgets/                    ← Reusable UI components
        └── common_widgets.dart        ← Loading, Error, Empty, Button, TextField
```

---

## 📊 File Statistics

### By Type:
- **Dart Files**: 20+
- **Lines of Code**: 3000+
- **Screen Components**: 8
- **State Providers**: 5
- **UI Widgets**: 15+ components

### By Category:
```
Features:
├── Auth: 3 files (2 screens + 1 provider)
├── Questionnaire: 3 files (2 screens + 1 provider)
├── Responses: 3 files (2 screens + 1 provider)
├── Recommendations: 2 files (1 screen + 1 provider)
├── Map: 1 file (provider)
├── Home: 1 file (screen)
└── Profile: 1 file (screen)

Core:
├── Services: 1 file
├── Constants: 2 files
└── Utils: 1 file

UI:
├── Widgets: 1 file (15+ components)

Configuration:
├── main.dart
├── router.dart
└── config.dart
```

---

## 🔑 Key Files Explained

### Entry Point
```
main.dart
  - Initializes ApiService
  - Sets up MultiProvider
  - Configures theme
  - Handles authentication check
```

### Configuration
```
config.dart
  - API base URL
  - Feature flags
  - Default values

api_constants.dart
  - All endpoint URLs
  - Path parameters
```

### State Management
```
*_provider.dart files
  - Extend ChangeNotifier
  - Connected to ApiService
  - Handle loading, error states
  - Notify UI on changes
```

### Screens
```
*_screen.dart files
  - StatelessWidget or StatefulWidget
  - Consume providers
  - Build UI
  - Handle user interaction
```

### Routing
```
router.dart
  - onGenerateRoute callback
  - Route name to screen mapping
  - Argument passing
```

---

## 🔄 Data Flow Architecture

```
UI (Screens)
    ↓ (call methods)
Providers (ChangeNotifier)
    ↓ (call methods)
Services (ApiService)
    ↓ (HTTP requests)
Backend API
    ↓ (HTTP responses)
Services (parse response)
    ↓ (update state)
Providers (notifyListeners)
    ↓ (rebuild widgets)
UI (reflects changes)
```

---

## 📦 Widget Component Tree

```
common_widgets.dart
├── LoadingWidget
│   ├── CircularProgressIndicator
│   └── Text (optional message)
│
├── ErrorWidget
│   ├── Icon
│   ├── Text (error message)
│   └── ElevatedButton (retry)
│
├── EmptyWidget
│   ├── Icon
│   └── Text (empty message)
│
├── CustomButton
│   ├── ElevatedButton
│   └── CircularProgressIndicator (conditional)
│
└── CustomTextFormField
    ├── Column
    ├── Text (label)
    └── TextFormField
        ├── decoration (border, hint)
        └── suffixIcon (conditional)
```

---

## 🎯 Feature Module Structure (Pattern)

Each feature module follows this structure:

```
features/feature_name/
├── 📁 providers/
│   └── feature_provider.dart     ← State management
│
├── 📁 screens/
│   ├── feature_list_screen.dart  ← List/main view
│   └── feature_detail_screen.dart ← Detail view (if needed)
│
└── 📁 models/                     ← (Optional, use API response directly)
```

---

## 🔗 Import Pattern

```dart
// Core imports
import '../../core/services/api_service.dart';
import '../../core/constants/api_constants.dart';
import '../../core/constants/app_strings.dart';

// Feature imports
import '../../features/auth/providers/auth_provider.dart';

// Widget imports
import '../../widgets/common_widgets.dart';

// Provider import
import 'package:provider/provider.dart';
```

---

## 📱 Screen Navigation Map

```
LoginScreen
    ↓ (register link)
RegisterScreen
    ↓ (login link)
HomeScreen (main)
    ├─→ QuestionnaireListScreen
    │   └─→ QuestionnaireDetailScreen (with ID)
    │       └─→ RecommendationsScreen
    │
    ├─→ ResponsesHistoryScreen
    │   └─→ ResponseDetailScreen (with ID)
    │
    ├─→ RecommendationsScreen
    │   ├─ Tab 1: Recommendations list
    │   └─ Tab 2: Map view
    │
    └─→ ProfileScreen
        └─→ LoginScreen (after logout)
```

---

## 🔐 Authentication Token Flow

```
User enters credentials
    ↓
Login endpoint called
    ↓
Backend returns token
    ↓
ApiService.setToken(token)
    ↓
Token saved to SharedPreferences
    ↓
AuthProvider.isAuthenticated = true
    ↓
UI rebuilds → HomeScreen displayed
    ↓
Every authenticated request includes:
Authorization: Bearer <token>
    ↓
If token invalid:
401 response
    ↓
Logout automatically
    ↓
Redirect to LoginScreen
```

---

## ⚙️ Provider Integration

### Setup in main.dart:
```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(
      create: (_) => AuthProvider(apiService),
    ),
    ChangeNotifierProvider(
      create: (_) => QuestionnaireProvider(apiService),
    ),
    // ... other providers
  ],
  child: const MyApp(),
)
```

### Usage in Screens:
```dart
// Read (one-time)
final provider = context.read<AuthProvider>();

// Watch (rebuild on change)
context.watch<AuthProvider>()

// Consumer widget
Consumer<AuthProvider>(
  builder: (context, provider, _) {
    // widget here
  }
)
```

---

## 📡 API Service Usage

```dart
// GET
await apiService.get(endpoint, requireAuth: true);

// POST
await apiService.post(endpoint, body, requireAuth: true);

// PATCH
await apiService.patch(endpoint, body, requireAuth: true);

// DELETE
await apiService.delete(endpoint, requireAuth: true);

// Response handling
if (response.success) {
  final data = response.data;
} else {
  final error = response.message;
}
```

---

## 🎨 Theme System

```
ThemeData configuration in main.dart
├── colorScheme (Material 3)
├── appBarTheme
├── cardTheme
├── inputDecorationTheme
└── darkTheme (Mirror setup)
```

---

## 📝 Code Organization Rules

1. **One file = One primary class**
2. **Feature modules are independent**
3. **Core layer shared across features**
4. **Screens call providers, not services directly**
5. **Providers call services, handle logic**
6. **Services handle HTTP only**

---

## 🚀 Extension Points

### Add New Feature:
1. Create `features/new_feature/` folder
2. Add `providers/new_feature_provider.dart`
3. Add screens in `screens/`
4. Add provider to `MultiProvider` in main.dart
5. Add route to `router.dart`

### Add New API Endpoint:
1. Add URL constant to `api_constants.dart`
2. Add method to provider
3. Call from screen

### Add New Widget:
1. Add to `common_widgets.dart`
2. Export and import where needed

---

**Total Project Files Created: 20+**
**Total Lines of Code: 3000+**
**Ready for Development! ✅**
