import 'package:flutter/material.dart';
import '../../../data/models/tier_item_model.dart';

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
      feedback: Opacity(
        opacity: 0.7,
        child: Image.network(
          tierItem.imageUrl,
          width: 80,
          height: 80,
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: Image.network(
          tierItem.imageUrl,
          width: 80,
          height: 80,
        ),
      ),
      child: Image.network(
        tierItem.imageUrl,
        width: 80,
        height: 80,
      ),
    );
  }
}
