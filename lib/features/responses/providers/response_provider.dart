import 'package:flutter/material.dart';
import 'package:screening_kesehatan_android/core/services/api_service.dart';
import 'package:screening_kesehatan_android/core/constants/api_constants.dart';

class ResponseProvider with ChangeNotifier {
  final ApiService _apiService;

  ResponseProvider(this._apiService);

  bool _isLoading = false;
  String? _errorMessage;
  List<Map<String, dynamic>> _responses = [];
  Map<String, dynamic>? _selectedResponse;
  Map<int, dynamic> _responseAnswers = {}; // id_pertanyaan: jawaban

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Map<String, dynamic>> get responses => _responses;
  Map<String, dynamic>? get selectedResponse => _selectedResponse;
  Map<int, dynamic> get responseAnswers => _responseAnswers;

  void setAnswer(int questionId, dynamic answer) {
    _responseAnswers[questionId] = answer;
    notifyListeners();
  }

  void clearAnswers() {
    _responseAnswers.clear();
    notifyListeners();
  }

  Future<bool> submitResponse(
    int questionnaireId, {
    required int userId,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    if (userId <= 0) {
      _isLoading = false;
      _errorMessage = 'User tidak valid';
      notifyListeners();
      return false;
    }

    final answers = _responseAnswers.entries.map((entry) {
      final value = entry.value;
      final answer = <String, dynamic>{'question_id': entry.key};

      if (value is int) {
        answer['option_id'] = value;
      } else if (value is num) {
        answer['value_number'] = value;
      } else if (value is String) {
        answer['value_text'] = value;
      }

      return answer;
    }).toList();

    final response = await _apiService.post(ApiConstants.responses, {
      'user_id': userId,
      'questionnaire_id': questionnaireId,
      'status': 'submitted',
      'answers': answers,
    }, requireAuth: true);

    _isLoading = false;

    if (response.success) {
      _errorMessage = null;
      _responseAnswers.clear();
      notifyListeners();
      return true;
    } else {
      _errorMessage = response.message;
      notifyListeners();
      return false;
    }
  }

  Future<void> getResponses() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.get(
      ApiConstants.responses,
      requireAuth: true,
    );

    _isLoading = false;

    if (response.success) {
      final data = response.data;
      if (data is List) {
        _responses = data.cast<Map<String, dynamic>>();
      } else if (data is Map && data['responses'] is List) {
        _responses = (data['responses'] as List).cast<Map<String, dynamic>>();
      }
      _errorMessage = null;
    } else {
      _errorMessage = response.message;
      _responses = [];
    }

    notifyListeners();
  }

  Future<void> getResponseDetail(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.get(
      ApiConstants.responseDetail(id),
      requireAuth: true,
    );

    _isLoading = false;

    if (response.success) {
      _selectedResponse = response.data as Map<String, dynamic>;
      _errorMessage = null;
    } else {
      _errorMessage = response.message;
      _selectedResponse = null;
    }

    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
