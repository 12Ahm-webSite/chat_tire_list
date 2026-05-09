import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/tier_model.dart';
import '../viewmodel/tier_viewmodel.dart';
import '../viewmodel/vote_viewmodel.dart';
import '../../profile/viewmodel/progress_viewmodel.dart';
import 'draggable_item.dart';

/// صف Tier واحد — يدعم Drag & Drop مع تسجيل التصويت
class TierRowWidget extends ConsumerWidget {
  final String tierListId;
  final TierRowModel tier;
  final void Function(String itemId)? onItemTap;

  const TierRowWidget({
    super.key,
    required this.tierListId,
    required this.tier,
    this.onItemTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DragTarget<Map<String, String>>(
      onAcceptWithDetails: (details) {
        final data = details.data;
        // نقل العنصر
        ref.read(tierViewModelProvider.notifier).moveItem(
              tierListId: tierListId,
              fromTierId: data['fromTierId']!,
              toTierId: tier.id,
              itemId: data['itemId']!,
            );

        // تسجيل تصويت تلقائي عند النقل
        ref.read(voteViewModelProvider.notifier).castVote(
              itemId: data['itemId']!,
              userId: 'user123',
              tierId: tier.id,
            );

        // تسجيل التقدم للشارات
        ref.read(progressViewModelProvider.notifier).recordVote();
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(vertical: 4),
          constraints: const BoxConstraints(minHeight: 90),
          decoration: BoxDecoration(
            color: Color(tier.color).withValues(alpha: isHovering ? 1.0 : 0.85),
            borderRadius: BorderRadius.circular(8),
            border: isHovering
                ? Border.all(color: Colors.white, width: 2)
                : null,
            boxShadow: isHovering
                ? [BoxShadow(color: Color(tier.color).withValues(alpha: 0.4), blurRadius: 8)]
                : null,
          ),
          child: Row(
            children: [
              // ===== عنوان الصف (قابل للتعديل) =====
              GestureDetector(
                onLongPress: () => _showEditDialog(context, ref),
                child: Container(
                  width: 60,
                  alignment: Alignment.center,
                  child: Text(
                    tier.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),

              // فاصل
              Container(width: 1, height: 70, color: Colors.black12),

              // ===== العناصر =====
              Expanded(
                child: tier.items.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            'اسحب هنا',
                            style: TextStyle(
                              color: Colors.black26,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      )
                    : ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        children: tier.items.map((item) {
                          return GestureDetector(
                            onTap: () => onItemTap?.call(item.id),
                            child: DraggableItem(
                              item: item,
                              fromTierId: tier.id,
                            ),
                          );
                        }).toList(),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ===== Dialog تعديل الاسم =====
  void _showEditDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController(text: tier.title);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Tier Name'),
        content: TextField(
          controller: controller,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newTitle = controller.text.trim();
              if (newTitle.isNotEmpty) {
                ref
                    .read(tierViewModelProvider.notifier)
                    .updateTierTitle(
                      tierListId: tierListId,
                      tierId: tier.id,
                      newTitle: newTitle,
                    );
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
