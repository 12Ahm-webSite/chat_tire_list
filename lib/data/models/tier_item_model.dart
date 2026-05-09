/// نموذج العنصر داخل الـ Tier — مع حقول التصويت
class TierItemModel {
  final String id;
  final String title;
  final String imageUrl;
  final int voteCount;
  final double averageScore;

  TierItemModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.voteCount = 0,
    this.averageScore = 0.0,
  });

  /// نسخة محدثة مع بيانات التصويت الجديدة
  TierItemModel copyWith({
    int? voteCount,
    double? averageScore,
  }) {
    return TierItemModel(
      id: id,
      title: title,
      imageUrl: imageUrl,
      voteCount: voteCount ?? this.voteCount,
      averageScore: averageScore ?? this.averageScore,
    );
  }

  factory TierItemModel.fromMap(Map<String, dynamic> map) {
    return TierItemModel(
      id: map['id'],
      title: map['title'],
      imageUrl: map['imageUrl'],
      voteCount: map['voteCount'] ?? 0,
      averageScore: (map['averageScore'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'voteCount': voteCount,
      'averageScore': averageScore,
    };
  }
}
