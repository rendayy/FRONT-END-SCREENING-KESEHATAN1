import 'package:flutter/material.dart';
import 'package:screening_kesehatan_android/core/services/api_service.dart';
import 'package:screening_kesehatan_android/core/constants/api_constants.dart';

class LocationProvider with ChangeNotifier {
  final ApiService _apiService;

  LocationProvider(this._apiService);

  bool _isLoading = false;
  String? _errorMessage;
  List<Map<String, dynamic>> _userLocations = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Map<String, dynamic>> get userLocations => _userLocations;

  Future<bool> createLocation({
    required int userId,
    required double latitude,
    required double longitude,
    String? name,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.post(ApiConstants.locations, {
      'user_id': userId,
      'latitude': latitude,
      'longitude': longitude,
      if (name != null) 'name': name,
    }, requireAuth: true);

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

  Future<void> getUserLocations(int userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.get(
      ApiConstants.userLocations(userId),
      requireAuth: true,
    );

    _isLoading = false;

    if (response.success) {
      final data = response.data;
      if (data is List) {
        _userLocations = data.cast<Map<String, dynamic>>();
      } else if (data is Map && data['locations'] is List) {
        _userLocations = (data['locations'] as List)
            .cast<Map<String, dynamic>>();
      }
      _errorMessage = null;
    } else {
      _errorMessage = response.message;
      _userLocations = [];
    }

    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
