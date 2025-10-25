import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../providers/fashion_provider.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedPromptType = 'default';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fashion Coordinator'),
        centerTitle: true,
      ),
      body: Consumer<FashionProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                const Text(
                  '나에게 어울리는 코디를 찾아보세요!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                const Text(
                  '전신 사진을 업로드하면 AI가 분석하여\n어울리는 코디를 추천해드립니다.',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // 이미지 선택 영역
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child:
                      provider.selectedImage != null
                          ? ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: _buildImageWidget(provider.selectedImage!),
                          )
                          : const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_photo_alternate,
                                  size: 60,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 10),
                                Text(
                                  '사진을 선택해주세요',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                ),

                const SizedBox(height: 20),

                // 버튼들
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                            () => _pickImage(context, ImageSource.camera),
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('카메라'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                            () => _pickImage(context, ImageSource.gallery),
                        icon: const Icon(Icons.photo_library),
                        label: const Text('갤러리'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // 프롬프트 타입 선택
                if (provider.selectedImage != null) ...[
                  const Text(
                    '분석 스타일을 선택해주세요:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _buildPromptTypeButton(
                          'default',
                          '기본',
                          Colors.purple,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildPromptTypeButton(
                          'business',
                          '비즈니스',
                          Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildPromptTypeButton(
                          'casual',
                          '캐주얼',
                          Colors.green,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildPromptTypeButton(
                          'special',
                          '특별한 날',
                          Colors.pink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],

                // 분석 버튼
                if (provider.selectedImage != null) ...[
                  ElevatedButton(
                    onPressed:
                        provider.isLoading
                            ? null
                            : () => _analyzeImage(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child:
                        provider.isLoading
                            ? const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text('분석 중...'),
                              ],
                            )
                            : const Text(
                              '코디 분석하기',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                  ),
                ],

                if (provider.error != null) ...[
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: Colors.red.shade700,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            provider.error!,
                            style: TextStyle(color: Colors.red.shade700),
                          ),
                        ),
                        IconButton(
                          onPressed: () => provider.setError(''),
                          icon: Icon(
                            Icons.close,
                            color: Colors.red.shade700,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    final provider = Provider.of<FashionProvider>(context, listen: false);

    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        // 웹과 데스크톱 모두에서 작동하도록 처리
        try {
          // 먼저 File로 시도 (데스크톱/모바일)
          final file = File(pickedFile.path);
          if (await file.exists()) {
            // 파일 크기 확인 (10MB 제한)
            final fileSize = await file.length();
            if (fileSize > 10 * 1024 * 1024) {
              provider.setError('이미지 파일이 너무 큽니다. 10MB 이하의 파일을 선택해주세요.');
              return;
            }
            provider.setSelectedImage(file);
          } else {
            // 웹에서는 bytes로 처리
            final bytes = await pickedFile.readAsBytes();
            if (bytes.length > 10 * 1024 * 1024) {
              provider.setError('이미지 파일이 너무 큽니다. 10MB 이하의 파일을 선택해주세요.');
              return;
            }
            provider.setSelectedImage(bytes);
          }
        } catch (e) {
          // 웹에서는 bytes로 처리
          try {
            final bytes = await pickedFile.readAsBytes();
            if (bytes.length > 10 * 1024 * 1024) {
              provider.setError('이미지 파일이 너무 큽니다. 10MB 이하의 파일을 선택해주세요.');
              return;
            }
            provider.setSelectedImage(bytes);
          } catch (bytesError) {
            provider.setError('이미지를 읽는 중 오류가 발생했습니다: ${bytesError.toString()}');
          }
        }
      }
    } catch (e) {
      String errorMessage = '이미지 선택 중 오류가 발생했습니다.';

      if (e.toString().contains('camera_access_denied')) {
        errorMessage = '카메라 접근 권한이 거부되었습니다. 설정에서 권한을 허용해주세요.';
      } else if (e.toString().contains('photo_access_denied')) {
        errorMessage = '갤러리 접근 권한이 거부되었습니다. 설정에서 권한을 허용해주세요.';
      } else if (e.toString().contains('camera_access_denied_without_prompt')) {
        errorMessage = '카메라 접근이 거부되었습니다. 앱 설정에서 카메라 권한을 허용해주세요.';
      } else if (e.toString().contains('photo_access_denied_without_prompt')) {
        errorMessage = '갤러리 접근이 거부되었습니다. 앱 설정에서 갤러리 권한을 허용해주세요.';
      } else {
        errorMessage = '이미지 선택 중 오류가 발생했습니다: ${e.toString()}';
      }

      provider.setError(errorMessage);
    }
  }

  Widget _buildPromptTypeButton(String type, String label, Color color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPromptType = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: _selectedPromptType == type ? color : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: _selectedPromptType == type ? color : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color:
                _selectedPromptType == type
                    ? Colors.white
                    : Colors.grey.shade700,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Future<void> _analyzeImage(BuildContext context) async {
    final provider = Provider.of<FashionProvider>(context, listen: false);

    print('=== 코디 분석 시작 ===');
    print('선택된 이미지: ${provider.selectedImage != null ? '있음' : '없음'}');
    print('선택된 프롬프트 타입: $_selectedPromptType');

    await provider.analyzeImage(_selectedPromptType);

    print('분석 완료 - 추천 개수: ${provider.recommendations.length}');
    print('에러: ${provider.error}');

    if (provider.recommendations.isNotEmpty) {
      print('결과 화면으로 이동');
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ResultScreen()),
      );
    } else {
      print('추천 결과가 없습니다');
      // 에러가 있다면 사용자에게 알림
      if (provider.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('분석 중 오류가 발생했습니다: ${provider.error}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Widget _buildImageWidget(dynamic imageData) {
    // 웹과 데스크톱 모두에서 작동하는 이미지 위젯
    if (imageData is File) {
      // 데스크톱/모바일에서 File 객체 사용
      return Image.file(
        imageData,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey.shade200,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, size: 50, color: Colors.red),
                  SizedBox(height: 8),
                  Text('이미지를 불러올 수 없습니다', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          );
        },
      );
    } else if (imageData is Uint8List) {
      // 웹에서 Uint8List 사용
      return Image.memory(
        imageData,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey.shade200,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, size: 50, color: Colors.red),
                  SizedBox(height: 8),
                  Text('이미지를 불러올 수 없습니다', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          );
        },
      );
    } else {
      // 기본 플레이스홀더
      return Container(
        color: Colors.grey.shade200,
        child: const Center(
          child: Icon(Icons.image, size: 50, color: Colors.grey),
        ),
      );
    }
  }
}
