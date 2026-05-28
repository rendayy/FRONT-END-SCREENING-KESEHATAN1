import 'package:flutter/foundation.dart';

class AppLogger {
  static void log(String message, {String tag = 'APP'}) {
    if (kDebugMode) {
      print('[$tag] $message');
    }
  }

  static void error(
    String message, {
    String tag = 'ERROR',
    StackTrace? stackTrace,
  }) {
    if (kDebugMode) {
      print('[$tag] $message');
      if (stackTrace != null) {
        print(stackTrace);
      }
    }
  }

  static void warning(String message, {String tag = 'WARNING'}) {
    if (kDebugMode) {
      print('[$tag] $message');
    }
  }
}

/// Utility untuk format data
class AppFormatters {
  static String formatCurrency(double amount) {
    return 'Rp${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}';
  }

  static String formatDateTime(String dateTime) {
    try {
      final dt = DateTime.parse(dateTime);
      return '${dt.day}/${dt.month}/${dt.year} ${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateTime;
    }
  }

  static String truncateString(String text, int length) {
    return text.length > length ? '${text.substring(0, length)}...' : text;
  }
}

/// Utility untuk validasi
class AppValidators {
  static String? validateEmail(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Email harus diisi';
    }
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(value!)) {
      return 'Email tidak valid';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Password harus diisi';
    }
    if ((value?.length ?? 0) < 6) {
      return 'Password minimal 6 karakter';
    }
    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Nomor telepon harus diisi';
    }
    if ((value?.length ?? 0) < 10) {
      return 'Nomor telepon tidak valid';
    }
    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value?.isEmpty ?? true) {
      return '$fieldName harus diisi';
    }
    return null;
  }
}

/// Extension untuk String
extension StringExtension on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String capitalizeWords() {
    return split(' ').map((word) => word.capitalize()).join(' ');
  }
}

/// Extension untuk List
extension ListExtension<T> on List<T> {
  T? firstOrNull() {
    return isEmpty ? null : first;
  }

  T? lastOrNull() {
    return isEmpty ? null : last;
  }
}
