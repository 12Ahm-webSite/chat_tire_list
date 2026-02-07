import 'tier_item_model.dart';

class TierRowModel {
  final String id;
  String title;
  final int color; // نخزن اللون كـ int
  final List<TierItemModel> items;

  TierRowModel({
    required this.id,
    required this.title,
    required this.color,
    required this.items,
  });

  factory TierRowModel.fromMap(Map<String, dynamic> map) {
    return TierRowModel(
      id: map['id'],
      title: map['title'],
      color: map['color'],
      items: (map['items'] as List)
          .map((e) => TierItemModel.fromMap(e))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'color': color,
      'items': items.map((e) => e.toMap()).toList(),
    };
  }
}
