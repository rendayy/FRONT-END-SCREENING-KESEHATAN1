import 'package:flutter/material.dart';
import 'package:screening_kesehatan_android/core/services/api_service.dart';
import 'package:screening_kesehatan_android/core/constants/api_constants.dart';

class QuestionnaireProvider with ChangeNotifier {
  final ApiService _apiService;

  QuestionnaireProvider(this._apiService);

  bool _isLoading = false;
  String? _errorMessage;
  List<Map<String, dynamic>> _questionnaires = [];
  Map<String, dynamic>? _selectedQuestionnaire;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Map<String, dynamic>> get questionnaires => _questionnaires;
  Map<String, dynamic>? get selectedQuestionnaire => _selectedQuestionnaire;

  Future<void> getQuestionnaires() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.get(ApiConstants.questionnaires);

    _isLoading = false;

    if (response.success) {
      final data = response.data;
      if (data is List) {
        _questionnaires = data.cast<Map<String, dynamic>>();
      } else if (data is Map && data['questionnaires'] is List) {
        _questionnaires = (data['questionnaires'] as List)
            .cast<Map<String, dynamic>>();
      }
      _errorMessage = null;
    } else {
      _errorMessage = response.message;
      _questionnaires = [];
    }

    notifyListeners();
  }

  Future<void> getQuestionnaireDetail(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _apiService.get(
      ApiConstants.questionnaireDetail(id),
    );

    _isLoading = false;

    if (response.success) {
      _selectedQuestionnaire = response.data as Map<String, dynamic>;
      _errorMessage = null;
    } else {
      _errorMessage = response.message;
      _selectedQuestionnaire = null;
    }

    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
