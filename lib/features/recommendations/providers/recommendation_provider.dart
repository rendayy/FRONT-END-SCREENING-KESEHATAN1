import 'package:flutter/material.dart';
import 'package:screening_kesehatan_android/core/services/api_service.dart';
import 'package:screening_kesehatan_android/core/constants/api_constants.dart';

class RecommendationProvider with ChangeNotifier {
  final ApiService _apiService;

  RecommendationProvider(this._apiService);

  bool _isLoading = false;
  String? _errorMessage;
  List<Map<String, dynamic>> _recommendations = [];
  List<Map<String, dynamic>> _serviceProviders = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Map<String, dynamic>> get recommendations => _recommendations;
  List<Map<String, dynamic>> get serviceProviders => _serviceProviders;

  Future<void> getRecommendations({
    String? riskLevel,
    int? userId,
    int limit = 20,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    String endpoint = ApiConstants.recommendations;
    List<String> params = [];

    if (riskLevel != null) {
      params.add('risk_level=$riskLevel');
    }
    if (userId != null) {
      params.add('user_id=$userId');
    }
    params.add('limit=$limit');

    if (params.isNotEmpty) {
      endpoint += '?${params.join('&')}';
    }

    final response = await _apiService.get(endpoint, requireAuth: true);

    _isLoading = false;

    if (response.success) {
      final data = response.data;
      if (data is List) {
        _recommendations = data.cast<Map<String, dynamic>>();
      } else if (data is Map && data['recommendations'] is List) {
        _recommendations = (data['recommendations'] as List)
            .cast<Map<String, dynamic>>();
      }
      _errorMessage = null;
    } else {
      _errorMessage = response.message;
      _recommendations = [];
    }

    notifyListeners();
  }

  Future<void> getRecommendationsByResponse(
    int responseId, {
    int limit = 20,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.get(
      '${ApiConstants.recommendationsByResponse(responseId)}?limit=$limit',
      requireAuth: true,
    );

    _isLoading = false;

    if (response.success) {
      final data = response.data;
      if (data is List) {
        _recommendations = data.cast<Map<String, dynamic>>();
      } else if (data is Map && data['recommendations'] is List) {
        _recommendations = (data['recommendations'] as List)
            .cast<Map<String, dynamic>>();
      }
      _errorMessage = null;
    } else {
      _errorMessage = response.message;
      _recommendations = [];
    }

    notifyListeners();
  }

  Future<void> getOverpassRecommendations({
    required double latitude,
    required double longitude,
    required double radius,
    String? serviceType,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService
        .post(ApiConstants.overpassRecommendations, {
          'lat': latitude,
          'lng': longitude,
          'radius': radius,
          if (serviceType != null) 'type': serviceType,
        }, requireAuth: true);

    _isLoading = false;

    if (response.success) {
      final data = response.data;
      if (data is List) {
        _serviceProviders = data.cast<Map<String, dynamic>>();
      } else if (data is Map && data['providers'] is List) {
        _serviceProviders = (data['providers'] as List)
            .cast<Map<String, dynamic>>();
      }
      _errorMessage = null;
    } else {
      _errorMessage = response.message;
      _serviceProviders = [];
    }

    notifyListeners();
  }

  Future<void> getServiceProviders() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.get(
      ApiConstants.providers,
      requireAuth: true,
    );

    _isLoading = false;

    if (response.success) {
      final data = response.data;
      if (data is List) {
        _serviceProviders = data.cast<Map<String, dynamic>>();
      } else if (data is Map && data['providers'] is List) {
        _serviceProviders = (data['providers'] as List)
            .cast<Map<String, dynamic>>();
      }
      _errorMessage = null;
    } else {
      _errorMessage = response.message;
      _serviceProviders = [];
    }

    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
