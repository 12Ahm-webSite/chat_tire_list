import 'tier_model.dart';

class TierListModel {
  final String id;
  final String title;
  final String ownerId;
  final DateTime createdAt;
  final List<TierRowModel> tiers;

  TierListModel({
    required this.id,
    required this.title,
    required this.ownerId,
    required this.createdAt,
    required this.tiers,
  });

  factory TierListModel.fromMap(Map<String, dynamic> map) {
    return TierListModel(
      id: map['id'],
      title: map['title'],
      ownerId: map['ownerId'],
      createdAt: DateTime.parse(map['createdAt']),
      tiers: (map['tiers'] as List)
          .map((e) => TierRowModel.fromMap(e))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'ownerId': ownerId,
      'createdAt': createdAt.toIso8601String(),
      'tiers': tiers.map((e) => e.toMap()).toList(),
    };
  }
}
