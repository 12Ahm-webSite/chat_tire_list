import 'package:flutter/material.dart';
import '../../../data/models/tier_item_model.dart';

class DraggableItem extends StatelessWidget {
  final TierItemModel item;
  final String fromTierId;

  const DraggableItem({
    super.key,
    required this.item,
    required this.fromTierId,
  });

  @override
  Widget build(BuildContext context) {
    return Draggable<Map<String, String>>(
      data: {
        'itemId': item.id,
        'fromTierId': fromTierId,
      },
      feedback: Opacity(
        opacity: 0.7,
        child: _itemBox(),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: _itemBox(),
      ),
      child: _itemBox(),
    );
  }

  Widget _itemBox() {
    return Container(
      width: 70,
      height: 70,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade800,
        borderRadius: BorderRadius.circular(6),
        image: DecorationImage(
          image: NetworkImage(item.imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
