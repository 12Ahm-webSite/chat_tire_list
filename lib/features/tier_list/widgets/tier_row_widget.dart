import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/tier_model.dart';
import '../viewmodel/tier_viewmodel.dart';
import 'draggable_item.dart';

class TierRowWidget extends ConsumerWidget {
  final String tierListId;
  final TierRowModel tier;

  const TierRowWidget({
    super.key,
    required this.tierListId,
    required this.tier,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DragTarget<Map<String, String>>(
      onAccept: (data) {
        ref.read(tierViewModelProvider.notifier).moveItem(
              tierListId: tierListId,
              fromTierId: data['fromTierId']!,
              toTierId: tier.id,
              itemId: data['itemId']!,
            );
      },
      builder: (context, candidateData, rejectedData) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          height: 90,
          decoration: BoxDecoration(
            color: Color(tier.color),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            children: [
              // ===== عنوان الصف (قابل للتعديل) =====
              GestureDetector(
                onLongPress: () {
                  _showEditDialog(context, ref);
                },
                child: Container(
                  width: 60,
                  alignment: Alignment.center,
                  child: Text(
                    tier.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              // ===== العناصر =====
              Expanded(
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: tier.items
                      .map(
                        (item) => DraggableItem(
                          item: item,
                          fromTierId: tier.id,
                        ),
                      )
                      .toList(),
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
