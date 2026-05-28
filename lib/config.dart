class AppConfig {
  // App Info
  static const String appName = 'Screening Kesehatan Mental';
  static const String appVersion = '1.0.0';

  // API Configuration
  static const String apiBaseUrl =
      'http://localhost:5000'; // Update with your backend URL

  // Default values
  static const int defaultRadius = 5000; // meters (5km)
  static const int defaultRecommendationLimit = 20;

  // Feature flags
  static const bool enableOfflineMode = false;
  static const bool enableDebugLogging = true;
}
