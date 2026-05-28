import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:screening_kesehatan_android/core/constants/api_constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  late SharedPreferences _prefs;
  String? _token;

  factory ApiService() {
    return _instance;
  }

  ApiService._internal();

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _token = _prefs.getString('auth_token');
  }

  void setToken(String token) {
    _token = token;
    _prefs.setString('auth_token', token);
  }

  void clearToken() {
    _token = null;
    _prefs.remove('auth_token');
  }

  String? getToken() => _token;

  bool isAuthenticated() => _token != null;

  Map<String, String> _getHeaders({bool requireAuth = false}) {
    Map<String, String> headers = {'Content-Type': 'application/json'};

    if (requireAuth && _token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }

    return headers;
  }

  Future<ApiResponse> post(
    String endpoint,
    Map<String, dynamic>? body, {
    bool requireAuth = false,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConstants.baseUrl}$endpoint'),
        headers: _getHeaders(requireAuth: requireAuth),
        body: jsonEncode(body ?? {}),
      );

      return _handleResponse(response);
    } catch (e) {
      return ApiResponse(success: false, message: 'Error: ${e.toString()}');
    }
  }

  Future<ApiResponse> get(String endpoint, {bool requireAuth = false}) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}$endpoint'),
        headers: _getHeaders(requireAuth: requireAuth),
      );

      return _handleResponse(response);
    } catch (e) {
      return ApiResponse(success: false, message: 'Error: ${e.toString()}');
    }
  }

  Future<ApiResponse> patch(
    String endpoint,
    Map<String, dynamic>? body, {
    bool requireAuth = false,
  }) async {
    try {
      final response = await http.patch(
        Uri.parse('${ApiConstants.baseUrl}$endpoint'),
        headers: _getHeaders(requireAuth: requireAuth),
        body: jsonEncode(body ?? {}),
      );

      return _handleResponse(response);
    } catch (e) {
      return ApiResponse(success: false, message: 'Error: ${e.toString()}');
    }
  }

  Future<ApiResponse> delete(
    String endpoint, {
    bool requireAuth = false,
  }) async {
    try {
      final response = await http.delete(
        Uri.parse('${ApiConstants.baseUrl}$endpoint'),
        headers: _getHeaders(requireAuth: requireAuth),
      );

      return _handleResponse(response);
    } catch (e) {
      return ApiResponse(success: false, message: 'Error: ${e.toString()}');
    }
  }

  ApiResponse _handleResponse(http.Response response) {
    try {
      final dynamic data = jsonDecode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return ApiResponse(
          success: true,
          data: data,
          message: data is Map && data['message'] is String
              ? data['message'] as String
              : 'Success',
        );
      }

      return ApiResponse(
        success: false,
        data: data,
        message: data is Map && data['message'] is String
            ? data['message'] as String
            : 'Error: ${response.statusCode}',
      );
    } catch (e) {
      return ApiResponse(success: false, message: 'Invalid response format');
    }
  }
}

class ApiResponse {
  final bool success;
  final dynamic data;
  final String message;

  ApiResponse({required this.success, this.data, required this.message});
}
