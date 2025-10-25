import 'package:flutter/material.dart';
import '../models/coordination.dart';
import '../services/ai_service.dart';

class FashionProvider extends ChangeNotifier {
  dynamic _selectedImage; // File 또는 Uint8List
  List<Coordination> _recommendations = [];
  bool _isLoading = false;
  String? _error;

  dynamic get selectedImage => _selectedImage;
  List<Coordination> get recommendations => _recommendations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final AIService _aiService = AIService();

  void setSelectedImage(dynamic image) {
    _selectedImage = image;
    _error = null;
    notifyListeners();
  }

  void setError(String error) {
    _error = error;
    notifyListeners();
  }

  Future<void> analyzeImage([String promptType = 'default']) async {
    if (_selectedImage == null) {
      print('선택된 이미지가 없습니다');
      return;
    }

    print('FashionProvider: 분석 시작 (프롬프트 타입: $promptType)');
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('AI 서비스 호출 중...');
      _recommendations = await _aiService.analyzeImage(
        _selectedImage!,
        promptType: promptType,
      );
      print('AI 서비스 호출 완료 - 추천 개수: ${_recommendations.length}');
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('AI 서비스 에러: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearResults() {
    _selectedImage = null;
    _recommendations = [];
    _error = null;
    notifyListeners();
  }
}
