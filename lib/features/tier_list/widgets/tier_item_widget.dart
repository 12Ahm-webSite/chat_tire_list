import 'package:flutter/material.dart';
import '../../../core/utils/image_helpers.dart';
import '../../../data/models/tier_item_model.dart';

/// ويدجت عنصر Tier مع صور مخزنة مؤقتاً
class TierItemWidget extends StatelessWidget {
  final TierItemModel tierItem;
  final String fromTierId;
  final void Function(String fromTierId, String toTierId, String itemId)
      onItemMoved;

  const TierItemWidget({
    super.key,
    required this.tierItem,
    required this.fromTierId,
    required this.onItemMoved,
  });

  @override
  Widget build(BuildContext context) {
    return Draggable<String>(
      data: tierItem.id,
      feedback: Material(
        color: Colors.transparent,
        child: Opacity(
          opacity: 0.7,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: buildSmartImage(tierItem.imageUrl, width: 60, height: 60),
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: buildSmartImage(tierItem.imageUrl, width: 80, height: 80),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: buildSmartImage(tierItem.imageUrl, width: 80, height: 80),
      ),
    );
  }
}
