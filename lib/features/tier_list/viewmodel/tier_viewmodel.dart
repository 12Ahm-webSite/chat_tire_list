import 'package:chat_tire_list/data/models/tier_item_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/tier_list_model.dart';
import '../../../data/models/tier_model.dart';
import '../../../data/repositories/tier_repository.dart';

class TierViewModel extends StateNotifier<List<TierListModel>> {
  final TierRepository _tierRepo;

  TierViewModel(this._tierRepo) : super([]) {
    // بيانات افتراضية للتجربة
    state = [
      TierListModel(
        id: '1',
        title: 'My First Tier List',
        ownerId: 'user123',
        createdAt: DateTime.now(),
        tiers: [
          TierRowModel(id: 'S', title: 'S', color: 0xFFFFD700, items: [
            TierItemModel(id: 'item1', title: 'Item 1', imageUrl: 'https://picsum.photos/80/80?1'),
            TierItemModel(id: 'item2', title: 'Item 2', imageUrl: 'https://picsum.photos/80/80?2'),
          ]),
          TierRowModel(id: 'A', title: 'A', color: 0xFF00FF00, items: [
            TierItemModel(id: 'item3', title: 'Item 3', imageUrl: 'https://picsum.photos/80/80?3'),
          ]),
          TierRowModel(id: 'B', title: 'B', color: 0xFF00BFFF, items: []),
          TierRowModel(id: 'C', title: 'C', color: 0xFFFF4500, items: []),
          TierRowModel(id: 'D', title: 'D', color: 0xFF808080, items: []),
        ],
      ),
    ];
  }

  /// إنشاء قائمة جديدة
  void createTierList(String title, String ownerId, List<TierRowModel> tiers) {
    final newTier = _tierRepo.createTierList(title, ownerId, tiers);
    state = [...state, newTier];
  }

  /// تحديث قائمة موجودة
  void updateTierList(TierListModel updated) {
    _tierRepo.updateTierList(updated);
    state = [
      for (final t in state) if (t.id == updated.id) updated else t,
    ];
  }

  /// تحديث اسم صف (S / A / B ...)
  void updateTierTitle({
    required String tierListId,
    required String tierId,
    required String newTitle,
  }) {
    final tierList = state.firstWhere((t) => t.id == tierListId);
    final tier = tierList.tiers.firstWhere((t) => t.id == tierId);
    tier.title = newTitle;
    updateTierList(tierList);
  }

  /// إضافة عنصر جديد إلى Unranked
  void addItemToUnranked({
    required String tierListId,
    required TierItemModel item,
  }) {
    final tierList = state.firstWhere((t) => t.id == tierListId);

    final unranked = tierList.tiers.firstWhere(
      (t) => t.id == 'U',
      orElse: () {
        final newTier = TierRowModel(
          id: 'U',
          title: 'Unranked',
          color: 0xFF444444,
          items: [],
        );
        tierList.tiers.add(newTier);
        return newTier;
      },
    );

    unranked.items.add(item);
    updateTierList(tierList);
  }

  /// نقل عنصر من صف لصف آخر (Drag & Drop)
  void moveItem({
    required String tierListId,
    required String fromTierId,
    required String toTierId,
    required String itemId,
  }) {
    final tierList = state.firstWhere((t) => t.id == tierListId);
    final fromTier =
        tierList.tiers.firstWhere((tier) => tier.id == fromTierId);
    final toTier = tierList.tiers.firstWhere((tier) => tier.id == toTierId);

    final item = fromTier.items.firstWhere((i) => i.id == itemId);
    fromTier.items.remove(item);
    toTier.items.add(item);

    updateTierList(tierList);
  }
}

/// Riverpod provider
final tierViewModelProvider =
    StateNotifierProvider<TierViewModel, List<TierListModel>>(
  (ref) => TierViewModel(TierRepository()),
);
