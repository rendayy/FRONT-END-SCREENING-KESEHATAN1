import 'package:flutter/material.dart';
import 'package:screening_kesehatan_android/core/services/api_service.dart';
import 'package:screening_kesehatan_android/core/constants/api_constants.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService;

  AuthProvider(this._apiService);

  bool _isLoading = false;
  String? _errorMessage;
  Map<String, dynamic>? _currentUser;
  bool _isAuthenticated = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Map<String, dynamic>? get currentUser => _currentUser;
  bool get isAuthenticated => _isAuthenticated;

  Future<bool> register({
    required String email,
    required String password,
    required String name,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.post(ApiConstants.register, {
      'email': email,
      'password': password,
      'name': name,
    });

    _isLoading = false;

    if (response.success) {
      _errorMessage = null;
      notifyListeners();
      return true;
    } else {
      _errorMessage = response.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({required String email, required String password}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.post(ApiConstants.login, {
      'email': email,
      'password': password,
    });

    _isLoading = false;

    if (response.success) {
      final data = response.data as Map<String, dynamic>;
      final token = data['token'] ?? data['access_token'];

      if (token != null) {
        _apiService.setToken(token);
        _currentUser = data['user'];
        _isAuthenticated = true;
        _errorMessage = null;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Token not found in response';
        notifyListeners();
        return false;
      }
    } else {
      _errorMessage = response.message;
      notifyListeners();
      return false;
    }
  }

  Future<void> getMe() async {
    if (!_apiService.isAuthenticated()) return;

    _isLoading = true;
    notifyListeners();

    final response = await _apiService.get(ApiConstants.me, requireAuth: true);

    _isLoading = false;

    if (response.success) {
      _currentUser = response.data;
      notifyListeners();
    }
  }

  Future<bool> logout() async {
    _isLoading = true;
    notifyListeners();

    final response = await _apiService.post(
      ApiConstants.logout,
      {},
      requireAuth: true,
    );

    _isLoading = false;

    if (response.success || response.data == null) {
      _apiService.clearToken();
      _currentUser = null;
      _isAuthenticated = false;
      _errorMessage = null;
      notifyListeners();
      return true;
    } else {
      _errorMessage = response.message;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
