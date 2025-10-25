class Coordination {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final List<String> items;
  final String style;
  final String occasion;
  final double confidence;

  Coordination({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.items,
    required this.style,
    required this.occasion,
    required this.confidence,
  });

  factory Coordination.fromJson(Map<String, dynamic> json) {
    return Coordination(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      items: List<String>.from(json['items'] ?? []),
      style: json['style'] ?? '',
      occasion: json['occasion'] ?? '',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'items': items,
      'style': style,
      'occasion': occasion,
      'confidence': confidence,
    };
  }
}


