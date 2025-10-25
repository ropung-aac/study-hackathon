import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../models/coordination.dart';
import '../config/api_config.dart';
import '../config/prompt_config.dart';

class AIService {
  // 실제 AI API 연동을 위한 기본 구조
  // Google Vision API, OpenAI API, 또는 다른 AI 서비스를 연동할 수 있습니다

  Future<List<Coordination>> analyzeImage(
    dynamic image, {
    String promptType = 'default',
  }) async {
    print('=== AI 분석 시작 ===');
    print('프롬프트 타입: $promptType');
    print('useMockData: ${ApiConfig.useMockData}');
    print('useOpenAI: ${ApiConfig.useOpenAI}');
    print('useGoogleVision: ${ApiConfig.useGoogleVision}');
    print('useAzureVision: ${ApiConfig.useAzureVision}');

    // 설정에 따라 다른 AI 서비스 사용
    if (ApiConfig.useMockData) {
      print('더미 데이터 사용');
      await Future.delayed(const Duration(seconds: 2)); // 로딩 시뮬레이션
      return _generateMockRecommendations();
    }

    if (ApiConfig.useGoogleVision) {
      print('Google Vision API 사용');
      return await _analyzeWithGoogleVision(image);
    }

    if (ApiConfig.useOpenAI) {
      print('OpenAI API 사용');
      return await _analyzeWithOpenAI(image, promptType);
    }

    if (ApiConfig.useAzureVision) {
      print('Azure Vision API 사용');
      return await _analyzeWithAzureVision(image);
    }

    // 기본값으로 더미 데이터 반환
    print('기본 더미 데이터 사용');
    await Future.delayed(const Duration(seconds: 2));
    return _generateMockRecommendations();
  }

  List<Coordination> _generateMockRecommendations() {
    return [
      Coordination(
        id: '1',
        title: '캐주얼 데일리 룩',
        description:
            '편안하고 세련된 일상 코디입니다. 베이직한 아이템들로 구성되어 있어 다양한 상황에서 활용할 수 있습니다.',
        imageUrl:
            'https://picsum.photos/400/600?random=${DateTime.now().millisecondsSinceEpoch + 1}',
        items: ['흰색 티셔츠', '청바지', '화이트 스니커즈', '데님 재킷'],
        style: '캐주얼',
        occasion: '데일리',
        confidence: 0.85,
      ),
      Coordination(
        id: '2',
        title: '비즈니스 캐주얼',
        description: '업무와 일상을 모두 아우르는 세련된 비즈니스 캐주얼 룩입니다.',
        imageUrl:
            'https://picsum.photos/400/600?random=${DateTime.now().millisecondsSinceEpoch + 2}',
        items: ['블라우스', '슬랙스', '로퍼', '블레이저'],
        style: '비즈니스 캐주얼',
        occasion: '업무',
        confidence: 0.78,
      ),
      Coordination(
        id: '3',
        title: '데이트 룩',
        description: '로맨틱하고 우아한 데이트 코디입니다. 특별한 순간을 더욱 빛나게 해줍니다.',
        imageUrl:
            'https://picsum.photos/400/600?random=${DateTime.now().millisecondsSinceEpoch + 3}',
        items: ['원피스', '힐', '가방', '액세서리'],
        style: '로맨틱',
        occasion: '데이트',
        confidence: 0.92,
      ),
    ];
  }

  // Google Vision API 연동
  Future<List<Coordination>> _analyzeWithGoogleVision(dynamic image) async {
    List<int> imageBytes = await _getImageBytes(image);
    String base64Image = base64Encode(imageBytes);

    final response = await http.post(
      Uri.parse(
        '${ApiConfig.googleVisionApiUrl}?key=${ApiConfig.googleVisionApiKey}',
      ),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'requests': [
          {
            'image': {'content': base64Image},
            'features': [
              {'type': 'LABEL_DETECTION', 'maxResults': 20},
              {'type': 'OBJECT_LOCALIZATION', 'maxResults': 20},
              {'type': 'FACE_DETECTION', 'maxResults': 10},
            ],
          },
        ],
      }),
    );

    if (response.statusCode == 200) {
      return _parseGoogleVisionResponse(response.body);
    } else {
      throw Exception('Google Vision API 호출 실패: ${response.statusCode}');
    }
  }

  // OpenAI API 연동
  Future<List<Coordination>> _analyzeWithOpenAI(
    dynamic image,
    String promptType,
  ) async {
    try {
      // API 키 확인
      if (ApiConfig.openAiApiKey == 'YOUR_OPENAI_API_KEY') {
        print('OpenAI API 키가 설정되지 않았습니다. .env 파일을 확인해주세요.');
        throw Exception('OpenAI API 키가 설정되지 않았습니다.');
      }

      List<int> imageBytes = await _getImageBytes(image);
      String base64Image = base64Encode(imageBytes);

      print('OpenAI API 호출 시작...');
      print('API 키: ${ApiConfig.openAiApiKey.substring(0, 10)}...');

      final response = await http.post(
        Uri.parse(ApiConfig.openAiApiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${ApiConfig.openAiApiKey}',
        },
        body: jsonEncode({
          'model': 'gpt-4o', // 최신 모델로 변경
          'messages': [
            {
              'role': 'user',
              'content': [
                {
                  'type': 'text',
                  'text': PromptConfig.getPromptByType(promptType),
                },
                {
                  'type': 'image_url',
                  'image_url': {'url': 'data:image/jpeg;base64,$base64Image'},
                },
              ],
            },
          ],
          'max_tokens': 2000,
        }),
      );

      print('OpenAI API 응답 상태: ${response.statusCode}');

      if (response.statusCode == 200) {
        print('OpenAI API 응답 성공');
        return _parseOpenAIResponse(response.body);
      } else {
        print('OpenAI API 에러: ${response.body}');
        throw Exception(
          'OpenAI API 호출 실패: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      print('OpenAI API 예외: $e');
      print('OpenAI API 실패, 더미 데이터로 폴백합니다.');
      return _generateMockRecommendations();
    }
  }

  // Azure Computer Vision API 연동
  Future<List<Coordination>> _analyzeWithAzureVision(dynamic image) async {
    List<int> imageBytes = await _getImageBytes(image);

    final response = await http.post(
      Uri.parse(
        '${ApiConfig.azureComputerVisionEndpoint}/vision/v3.2/analyze?visualFeatures=Tags,Objects,Faces',
      ),
      headers: {
        'Content-Type': 'application/octet-stream',
        'Ocp-Apim-Subscription-Key': ApiConfig.azureComputerVisionKey,
      },
      body: imageBytes,
    );

    if (response.statusCode == 200) {
      return _parseAzureVisionResponse(response.body);
    } else {
      throw Exception('Azure Vision API 호출 실패: ${response.statusCode}');
    }
  }

  List<Coordination> _parseGoogleVisionResponse(String responseBody) {
    try {
      final data = jsonDecode(responseBody);
      final responses = data['responses'] as List;

      if (responses.isNotEmpty) {
        final response = responses.first;
        final labels = response['labelAnnotations'] as List? ?? [];
        final objects = response['localizedObjectAnnotations'] as List? ?? [];

        // 라벨과 객체 정보를 바탕으로 코디 추천 생성
        return _generateRecommendationsFromAnalysis(labels, objects);
      }
    } catch (e) {
      print('Google Vision 응답 파싱 오류: $e');
    }

    return _generateMockRecommendations();
  }

  List<Coordination> _parseOpenAIResponse(String responseBody) {
    try {
      print('OpenAI 응답 파싱 시작...');
      final data = jsonDecode(responseBody);
      final choices = data['choices'] as List;

      if (choices.isNotEmpty) {
        final content = choices.first['message']['content'] as String;
        print('OpenAI 응답 내용: $content');

        // JSON 형식으로 파싱 시도
        try {
          // JSON 부분만 추출
          final jsonStart = content.indexOf('{');
          final jsonEnd = content.lastIndexOf('}') + 1;

          if (jsonStart != -1 && jsonEnd > jsonStart) {
            final jsonString = content.substring(jsonStart, jsonEnd);
            final jsonData = jsonDecode(jsonString);
            final recommendations = jsonData['recommendations'] as List;

            return recommendations
                .map(
                  (rec) => Coordination(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: rec['title'] ?? '추천 코디',
                    description: rec['description'] ?? '',
                    imageUrl:
                        'https://picsum.photos/400/600?random=${DateTime.now().millisecondsSinceEpoch}',
                    items: List<String>.from(rec['items'] ?? []),
                    style: rec['style'] ?? '캐주얼',
                    occasion: rec['occasion'] ?? '데일리',
                    confidence: (rec['confidence'] ?? 0.8).toDouble(),
                  ),
                )
                .toList();
          }
        } catch (jsonError) {
          print('JSON 파싱 실패, 텍스트 파싱 시도: $jsonError');
        }

        // JSON 파싱 실패 시 텍스트에서 정보 추출
        return _parseOpenAIContent(content);
      }
    } catch (e) {
      print('OpenAI 응답 파싱 오류: $e');
    }

    print('OpenAI 응답 파싱 실패, 더미 데이터 반환');
    return _generateMockRecommendations();
  }

  List<Coordination> _parseAzureVisionResponse(String responseBody) {
    try {
      final data = jsonDecode(responseBody);
      final tags = data['tags'] as List? ?? [];
      final objects = data['objects'] as List? ?? [];

      // Azure Vision 분석 결과를 바탕으로 코디 추천 생성
      return _generateRecommendationsFromAnalysis(tags, objects);
    } catch (e) {
      print('Azure Vision 응답 파싱 오류: $e');
    }

    return _generateMockRecommendations();
  }

  List<Coordination> _generateRecommendationsFromAnalysis(
    List labels,
    List objects,
  ) {
    // 실제 AI 분석 결과를 바탕으로 코디 추천을 생성하는 로직
    // 여기서는 간단한 예시로 더미 데이터를 반환
    return _generateMockRecommendations();
  }

  List<Coordination> _parseOpenAIContent(String content) {
    try {
      print('텍스트 파싱 시작...');

      // 텍스트에서 코디 정보 추출
      final List<Coordination> recommendations = [];

      // 간단한 패턴 매칭으로 정보 추출
      final lines = content.split('\n');
      String currentTitle = '';
      String currentDescription = '';
      String currentStyle = '';
      String currentOccasion = '';
      List<String> currentItems = [];
      double currentConfidence = 0.8;

      for (String line in lines) {
        line = line.trim();

        if (line.contains('제목') || line.contains('Title')) {
          currentTitle = line.split(':').last.trim();
        } else if (line.contains('설명') || line.contains('Description')) {
          currentDescription = line.split(':').last.trim();
        } else if (line.contains('스타일') || line.contains('Style')) {
          currentStyle = line.split(':').last.trim();
        } else if (line.contains('상황') || line.contains('Occasion')) {
          currentOccasion = line.split(':').last.trim();
        } else if (line.contains('아이템') || line.contains('Items')) {
          final itemsText = line.split(':').last.trim();
          currentItems =
              itemsText.split(',').map((item) => item.trim()).toList();
        }

        // 새로운 코디 시작점 감지
        if (line.contains('코디') && line.contains('추천') ||
            line.contains('Recommendation') && line.contains('1') ||
            line.contains('Recommendation') && line.contains('2') ||
            line.contains('Recommendation') && line.contains('3')) {
          if (currentTitle.isNotEmpty) {
            recommendations.add(
              Coordination(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: currentTitle,
                description: currentDescription,
                imageUrl:
                    'https://picsum.photos/400/600?random=${DateTime.now().millisecondsSinceEpoch}',
                items: currentItems,
                style: currentStyle.isNotEmpty ? currentStyle : '캐주얼',
                occasion: currentOccasion.isNotEmpty ? currentOccasion : '데일리',
                confidence: currentConfidence,
              ),
            );
          }

          // 다음 코디를 위해 초기화
          currentTitle = '';
          currentDescription = '';
          currentStyle = '';
          currentOccasion = '';
          currentItems = [];
        }
      }

      // 마지막 코디 추가
      if (currentTitle.isNotEmpty) {
        recommendations.add(
          Coordination(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: currentTitle,
            description: currentDescription,
            imageUrl:
                'https://picsum.photos/400/600?random=${DateTime.now().millisecondsSinceEpoch}',
            items: currentItems,
            style: currentStyle.isNotEmpty ? currentStyle : '캐주얼',
            occasion: currentOccasion.isNotEmpty ? currentOccasion : '데일리',
            confidence: currentConfidence,
          ),
        );
      }

      if (recommendations.isNotEmpty) {
        print('텍스트 파싱 성공: ${recommendations.length}개 추천 생성');
        return recommendations;
      }
    } catch (e) {
      print('텍스트 파싱 오류: $e');
    }

    print('텍스트 파싱 실패, 더미 데이터 반환');
    return _generateMockRecommendations();
  }

  // 웹과 데스크톱 모두에서 작동하는 이미지 바이트 가져오기
  Future<List<int>> _getImageBytes(dynamic image) async {
    if (image is File) {
      // 데스크톱/모바일에서 File 객체
      return await image.readAsBytes();
    } else if (image is Uint8List) {
      // 웹에서 Uint8List
      return image;
    } else {
      throw Exception('지원되지 않는 이미지 타입입니다.');
    }
  }
}
