/// String constants
class AppStrings {
  // Common
  static const String appName = 'Screening Kesehatan Mental';
  static const String loading = 'Memuat...';
  static const String error = 'Terjadi kesalahan';
  static const String retry = 'Coba Lagi';
  static const String cancel = 'Batal';
  static const String save = 'Simpan';
  static const String delete = 'Hapus';
  static const String close = 'Tutup';

  // Auth
  static const String login = 'Masuk';
  static const String register = 'Daftar';
  static const String logout = 'Keluar';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String name = 'Nama Lengkap';
  static const String confirmPassword = 'Konfirmasi Password';
  static const String alreadyHaveAccount = 'Sudah punya akun?';
  static const String dontHaveAccount = 'Belum punya akun?';
  static const String loginHere = 'Masuk di sini';
  static const String registerHere = 'Daftar di sini';

  // Questionnaire
  static const String questionnaire = 'Kuesioner';
  static const String questionnaires = 'Kuesioner';
  static const String questionnaireList = 'Daftar Kuesioner';
  static const String fillQuestionnaire = 'Isi Kuesioner';
  static const String submitResponse = 'Kirim Respons';
  static const String responseSubmitted = 'Respons berhasil dikirim!';

  // Recommendations
  static const String recommendation = 'Rekomendasi';
  static const String recommendations = 'Rekomendasi & Layanan';
  static const String viewRecommendations = 'Lihat Rekomendasi';
  static const String noRecommendations = 'Tidak ada rekomendasi tersedia';

  // Map
  static const String map = 'Peta Layanan';
  static const String location = 'Lokasi';
  static const String getCurrentLocation = 'Dapatkan Lokasi Saya';
  static const String nearbyServices = 'Layanan Terdekat';
  static const String serviceProvider = 'Penyedia Layanan';

  // Profile
  static const String profile = 'Profil';
  static const String userProfile = 'Profil Pengguna';
  static const String personalInfo = 'Informasi Pribadi';
  static const String settings = 'Pengaturan';

  // History
  static const String history = 'Riwayat';
  static const String responseHistory = 'Riwayat Respons';
  static const String noHistory = 'Anda belum memiliki riwayat respons';

  // Errors
  static const String networkError = 'Koneksi internet gagal';
  static const String invalidCredentials = 'Email atau password salah';
  static const String userNotFound = 'Pengguna tidak ditemukan';
  static const String invalidEmail = 'Email tidak valid';
  static const String passwordTooShort = 'Password minimal 6 karakter';
  static const String passwordsNotMatch = 'Password tidak cocok';
  static const String fieldRequired = 'Harus diisi';
}

/// Color constants
class AppColors {
  static const int primaryColor = 0xFF2196F3; // Blue
  static const int secondaryColor = 0xFF4CAF50; // Green
  static const int accentColor = 0xFFFFC107; // Amber
  static const int errorColor = 0xFFF44336; // Red
  static const int successColor = 0xFF4CAF50; // Green
  static const int warningColor = 0xFFFF9800; // Orange
  static const int infoColor = 0xFF2196F3; // Blue

  // Risk level colors
  static const int highRiskColor = 0xFFF44336; // Red
  static const int mediumRiskColor = 0xFFFF9800; // Orange
  static const int lowRiskColor = 0xFF4CAF50; // Green
}

/// Size constants
class AppSizes {
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  static const double borderRadiusSmall = 4.0;
  static const double borderRadiusMedium = 8.0;
  static const double borderRadiusLarge = 12.0;

  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeXLarge = 48.0;
}

/// Duration constants
class AppDurations {
  static const Duration shortDuration = Duration(milliseconds: 300);
  static const Duration mediumDuration = Duration(milliseconds: 500);
  static const Duration longDuration = Duration(milliseconds: 1000);
}
