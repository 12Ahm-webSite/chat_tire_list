class TierItemModel {
  final String id;
  final String title;
  final String imageUrl;

  TierItemModel({
    required this.id,
    required this.title,
    required this.imageUrl,
  });

  factory TierItemModel.fromMap(Map<String, dynamic> map) {
    return TierItemModel(
      id: map['id'],
      title: map['title'],
      imageUrl: map['imageUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
    };
  }
}
