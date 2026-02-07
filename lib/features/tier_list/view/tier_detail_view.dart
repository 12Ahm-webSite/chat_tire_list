import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/models/tier_item_model.dart';
import '../viewmodel/tier_viewmodel.dart';
import '../widgets/tier_row_widget.dart';

class TierDetailView extends ConsumerWidget {
  final String tierListId;

  const TierDetailView({super.key, required this.tierListId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tierLists = ref.watch(tierViewModelProvider);
    final tierList =
        tierLists.firstWhere((t) => t.id == tierListId);

    return Scaffold(
      appBar: AppBar(
        title: Text(tierList.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_photo_alternate),
            onPressed: () => _pickImage(context, ref),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: tierList.tiers
            .map(
              (tier) => TierRowWidget(
                tierListId: tierListId,
                tier: tier,
              ),
            )
            .toList(),
      ),
    );
  }

  Future<void> _pickImage(BuildContext context, WidgetRef ref) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) return;

    final newItem = TierItemModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'New Item',
      imageUrl: image.path,
    );

    ref.read(tierViewModelProvider.notifier).addItemToUnranked(
          tierListId: tierListId,
          item: newItem,
        );
  }
}
