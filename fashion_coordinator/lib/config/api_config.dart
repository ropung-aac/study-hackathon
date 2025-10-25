import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  // Google Vision API 설정
  static String get googleVisionApiKey =>
      dotenv.env['GOOGLE_VISION_API_KEY'] ?? 'YOUR_GOOGLE_VISION_API_KEY';
  static const String googleVisionApiUrl =
      'https://vision.googleapis.com/v1/images:annotate';

  // OpenAI API 설정
  static String get openAiApiKey {
    final key = dotenv.env['OPENAI_API_KEY'] ?? 'YOUR_OPENAI_API_KEY';
    print('OpenAI API Key: ${key.substring(0, 10)}...'); // 디버깅용 로그
    return key;
  }

  static const String openAiApiUrl =
      'https://api.openai.com/v1/chat/completions';

  // 기타 AI 서비스 설정
  static String get azureComputerVisionKey =>
      dotenv.env['AZURE_VISION_KEY'] ?? 'YOUR_AZURE_VISION_KEY';
  static String get azureComputerVisionEndpoint =>
      dotenv.env['AZURE_VISION_ENDPOINT'] ?? 'YOUR_AZURE_VISION_ENDPOINT';

  // API 사용 여부 설정
  static const bool useGoogleVision = false;
  static const bool useOpenAI = true; // OpenAI API 사용
  static const bool useAzureVision = false;
  static const bool useMockData = false; // 실제 AI 분석 사용
}
