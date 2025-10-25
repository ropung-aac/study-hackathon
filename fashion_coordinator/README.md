# Fashion Coordinator

전신 사진을 분석하여 어울리는 패션 코디를 추천해주는 Flutter 앱입니다.

## 주요 기능

- 📸 **이미지 업로드**: 카메라 촬영 또는 갤러리에서 사진 선택
- 🤖 **AI 이미지 분석**: Google Vision API, OpenAI API, Azure Vision API 지원
- 👗 **코디 추천**: 개인에게 어울리는 스타일 추천
- 💾 **결과 저장**: 추천된 코디 저장 및 공유 기능
- 📱 **반응형 UI**: 모던하고 직관적인 사용자 인터페이스

## 기술 스택

- **Frontend**: Flutter 3.7.2+
- **State Management**: Provider
- **Image Processing**: image_picker, cached_network_image
- **HTTP Client**: http
- **AI Services**: Google Vision API, OpenAI API, Azure Computer Vision

## 설치 및 실행

### 1. 프로젝트 클론

```bash
git clone <repository-url>
cd fashion_coordinator
```

### 2. 의존성 설치

```bash
flutter pub get
```

### 3. AI API 설정

`lib/config/api_config.dart` 파일에서 API 키를 설정하세요:

```dart
class ApiConfig {
  // Google Vision API
  static const String googleVisionApiKey = 'YOUR_GOOGLE_VISION_API_KEY';

  // OpenAI API
  static const String openAiApiKey = 'YOUR_OPENAI_API_KEY';

  // Azure Computer Vision
  static const String azureComputerVisionKey = 'YOUR_AZURE_VISION_KEY';
  static const String azureComputerVisionEndpoint = 'YOUR_AZURE_VISION_ENDPOINT';

  // 사용할 AI 서비스 선택
  static const bool useGoogleVision = false;
  static const bool useOpenAI = false;
  static const bool useAzureVision = false;
  static const bool useMockData = true; // 개발용 더미 데이터
}
```

### 4. 앱 실행

```bash
flutter run
```

## 프로젝트 구조

```
lib/
├── config/
│   └── api_config.dart          # API 설정
├── models/
│   └── coordination.dart        # 코디 데이터 모델
├── providers/
│   └── fashion_provider.dart   # 상태 관리
├── screens/
│   ├── home_screen.dart         # 메인 화면
│   └── result_screen.dart       # 결과 화면
├── services/
│   └── ai_service.dart          # AI API 연동
└── main.dart                    # 앱 진입점
```

## AI API 연동 가이드

### Google Vision API

1. [Google Cloud Console](https://console.cloud.google.com/)에서 프로젝트 생성
2. Vision API 활성화
3. API 키 생성 및 설정

### OpenAI API

1. [OpenAI Platform](https://platform.openai.com/)에서 계정 생성
2. API 키 생성
3. GPT-4 Vision 모델 사용

### Azure Computer Vision

1. [Azure Portal](https://portal.azure.com/)에서 Computer Vision 리소스 생성
2. API 키와 엔드포인트 확인
3. 설정 파일에 추가

## 주요 화면

### 홈 화면

- 이미지 선택 (카메라/갤러리)
- AI 분석 시작
- 로딩 상태 표시

### 결과 화면

- 추천 코디 목록
- 각 코디의 상세 정보
- 저장 및 공유 기능

## 개발 로드맵

- [ ] 실제 AI API 연동 완성
- [ ] 사용자 프로필 및 선호도 학습
- [ ] 코디 히스토리 관리
- [ ] 소셜 공유 기능
- [ ] 오프라인 모드 지원
- [ ] 다국어 지원

## 라이선스

MIT License

## 기여하기

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 문의

프로젝트에 대한 문의사항이 있으시면 이슈를 생성해주세요.
