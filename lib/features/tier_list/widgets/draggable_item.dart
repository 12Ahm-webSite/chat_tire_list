import 'package:flutter/material.dart';
import '../../../core/utils/image_helpers.dart';
import '../../../data/models/tier_item_model.dart';

/// عنصر قابل للسحب مع تخزين مؤقت للصور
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
      feedback: Material(
        color: Colors.transparent,
        child: Opacity(
          opacity: 0.8,
          child: _itemBox(size: 60),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: _itemBox(),
      ),
      child: _itemBox(),
    );
  }

  Widget _itemBox({double size = 70}) {
    return Container(
      width: size,
      height: size,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade800,
        borderRadius: BorderRadius.circular(6),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          buildSmartImage(item.imageUrl, width: size, height: size),
          // شارة عدد الأصوات
          if (item.voteCount > 0)
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${item.voteCount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
