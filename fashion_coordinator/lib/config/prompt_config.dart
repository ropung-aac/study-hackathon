class PromptConfig {
  // 기본 패션 분석 프롬프트
  static const String defaultFashionPrompt = '''이 이미지를 분석하여 어울리는 패션 코디를 추천해주세요. 
다음 JSON 형식으로 3가지 코디를 추천해주세요:

{
  "recommendations": [
    {
      "title": "코디 제목",
      "description": "상세 설명",
      "style": "스타일",
      "occasion": "상황",
      "items": ["아이템1", "아이템2", "아이템3"],
      "confidence": 0.85
    }
  ]
}

스타일: 캐주얼, 비즈니스, 로맨틱, 스포티, 클래식 등
상황: 데일리, 업무, 데이트, 파티, 운동 등
아이템: 구체적인 의류나 액세서리 이름
confidence: 0.0~1.0 사이의 신뢰도''';

  // 비즈니스 캐주얼 전용 프롬프트
  static const String businessPrompt =
      '''이 이미지를 분석하여 비즈니스 캐주얼에 어울리는 패션 코디를 추천해주세요.
업무 환경에 적합한 세련되고 전문적인 스타일을 중심으로 3가지 코디를 추천해주세요.

{
  "recommendations": [
    {
      "title": "비즈니스 코디 제목",
      "description": "업무 환경에 적합한 설명",
      "style": "비즈니스 캐주얼",
      "occasion": "업무",
      "items": ["정장 아이템들"],
      "confidence": 0.85
    }
  ]
}''';

  // 캐주얼 데일리 전용 프롬프트
  static const String casualPrompt =
      '''이 이미지를 분석하여 일상생활에 어울리는 캐주얼 패션 코디를 추천해주세요.
편안하고 세련된 데일리 룩을 중심으로 3가지 코디를 추천해주세요.

{
  "recommendations": [
    {
      "title": "캐주얼 코디 제목",
      "description": "일상생활에 적합한 설명",
      "style": "캐주얼",
      "occasion": "데일리",
      "items": ["캐주얼 아이템들"],
      "confidence": 0.85
    }
  ]
}''';

  // 특별한 날 전용 프롬프트
  static const String specialPrompt = '''이 이미지를 분석하여 특별한 날에 어울리는 패션 코디를 추천해주세요.
데이트, 파티, 특별한 모임 등에 적합한 우아하고 세련된 스타일을 중심으로 3가지 코디를 추천해주세요.

{
  "recommendations": [
    {
      "title": "특별한 날 코디 제목",
      "description": "특별한 날에 적합한 설명",
      "style": "로맨틱 또는 클래식",
      "occasion": "데이트 또는 파티",
      "items": ["특별한 아이템들"],
      "confidence": 0.85
    }
  ]
}''';

  // 프롬프트 타입별 선택
  static String getPromptByType(String type) {
    switch (type.toLowerCase()) {
      case 'business':
        return businessPrompt;
      case 'casual':
        return casualPrompt;
      case 'special':
        return specialPrompt;
      default:
        return defaultFashionPrompt;
    }
  }

  // 사용자 정의 프롬프트 생성
  static String createCustomPrompt({
    required String style,
    required String occasion,
    required String ageGroup,
    required String season,
  }) {
    return '''이 이미지를 분석하여 $ageGroup에게 어울리는 $season $style 스타일의 $occasion 패션 코디를 추천해주세요.

{
  "recommendations": [
    {
      "title": "맞춤형 코디 제목",
      "description": "$ageGroup에게 어울리는 $season $style 스타일 설명",
      "style": "$style",
      "occasion": "$occasion",
      "items": ["맞춤형 아이템들"],
      "confidence": 0.85
    }
  ]
}''';
  }
}
