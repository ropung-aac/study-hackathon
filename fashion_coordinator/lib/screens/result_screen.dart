import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fashion_provider.dart';
import '../models/coordination.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('추천 코디'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => _showSaveDialog(context),
            icon: const Icon(Icons.bookmark_add),
            tooltip: '저장하기',
          ),
        ],
      ),
      body: Consumer<FashionProvider>(
        builder: (context, provider, child) {
          print('ResultScreen: 추천 개수 ${provider.recommendations.length}');

          if (provider.recommendations.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text(
                    '추천 결과가 없습니다',
                    style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '다른 이미지로 다시 시도해보세요',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('다시 시도'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.recommendations.length,
            itemBuilder: (context, index) {
              final coordination = provider.recommendations[index];
              return _buildCoordinationCard(context, coordination);
            },
          );
        },
      ),
    );
  }

  Widget _buildCoordinationCard(
    BuildContext context,
    Coordination coordination,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 이미지
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: _buildImageWidget(coordination.imageUrl),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 제목과 신뢰도
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        coordination.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${(coordination.confidence * 100).toInt()}%',
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // 스타일과 상황
                Row(
                  children: [
                    _buildChip(coordination.style, Colors.blue),
                    const SizedBox(width: 8),
                    _buildChip(coordination.occasion, Colors.orange),
                  ],
                ),

                const SizedBox(height: 12),

                // 설명
                Text(
                  coordination.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 16),

                // 아이템 리스트
                const Text(
                  '포함 아이템:',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children:
                      coordination.items.map((item) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.purple.shade50,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.purple.shade200),
                          ),
                          child: Text(
                            item,
                            style: TextStyle(
                              color: Colors.purple.shade700,
                              fontSize: 12,
                            ),
                          ),
                        );
                      }).toList(),
                ),

                const SizedBox(height: 16),

                // 액션 버튼들
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed:
                            () => _shareCoordination(context, coordination),
                        icon: const Icon(Icons.share, size: 18),
                        label: const Text('공유'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.purple,
                          side: const BorderSide(color: Colors.purple),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                            () => _saveCoordination(context, coordination),
                        icon: const Icon(Icons.bookmark, size: 18),
                        label: const Text('저장'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color.withOpacity(0.8),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  void _shareCoordination(BuildContext context, Coordination coordination) {
    // 공유 기능 구현
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('공유 기능은 곧 추가될 예정입니다.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _saveCoordination(BuildContext context, Coordination coordination) {
    // 저장 기능 구현
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${coordination.title}이(가) 저장되었습니다.'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(label: '확인', onPressed: () {}),
      ),
    );
  }

  Widget _buildImageWidget(String imageUrl) {
    print('이미지 URL: $imageUrl'); // 디버그용 로그

    return SizedBox(
      width: double.infinity,
      height: 250,
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }
          return Container(
            color: Colors.grey.shade200,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 8),
                  Text('이미지 로딩 중...', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          print('이미지 로딩 에러: $error, URL: $imageUrl');
          // 에러 발생 시 대체 이미지 표시
          return Container(
            color: Colors.grey.shade200,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.checkroom,
                    size: 80,
                    color: Colors.purple.shade300,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '패션 코디 이미지',
                    style: TextStyle(
                      color: Colors.purple.shade600,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '네트워크 연결을 확인해주세요',
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showSaveDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('모든 추천 저장'),
            content: const Text('현재 추천된 모든 코디를 저장하시겠습니까?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('취소'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('모든 추천이 저장되었습니다.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                child: const Text('저장'),
              ),
            ],
          ),
    );
  }
}
