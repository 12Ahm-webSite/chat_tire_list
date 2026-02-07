import 'package:chat_tire_list/data/models/tier_model.dart';

import '../models/tier_list_model.dart';
import 'package:uuid/uuid.dart';

class TierRepository {
  final List<TierListModel> _tierLists = [];
  final _uuid = const Uuid();

  List<TierListModel> getAll() => _tierLists;

  TierListModel createTierList(String title, String ownerId, List<TierRowModel> tiers) {
    final tierList = TierListModel(
      id: _uuid.v4(),
      title: title,
      ownerId: ownerId,
      createdAt: DateTime.now(),
      tiers: tiers,
    );
    _tierLists.add(tierList);
    return tierList;
  }

  void updateTierList(TierListModel updated) {
    final index = _tierLists.indexWhere((t) => t.id == updated.id);
    if (index != -1) {
      _tierLists[index] = updated;
    }
  }
}
  