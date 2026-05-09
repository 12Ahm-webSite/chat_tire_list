import 'dart:async';
import '../models/tier_list_model.dart';
import '../models/tier_model.dart';
import 'package:uuid/uuid.dart';

/// مستودع القوائم — مع دعم البث اللحظي (Streams)
class TierRepository {
  final List<TierListModel> _tierLists = [];
  final _uuid = const Uuid();
  final _controller = StreamController<List<TierListModel>>.broadcast();

  Stream<List<TierListModel>> get tierListsStream => _controller.stream;

  List<TierListModel> getAll() => List.unmodifiable(_tierLists);

  TierListModel createTierList(
      String title, String ownerId, List<TierRowModel> tiers) {
    final tierList = TierListModel(
      id: _uuid.v4(),
      title: title,
      ownerId: ownerId,
      createdAt: DateTime.now(),
      tiers: tiers,
    );
    _tierLists.add(tierList);
    _controller.add(List.unmodifiable(_tierLists));
    return tierList;
  }

  void updateTierList(TierListModel updated) {
    final index = _tierLists.indexWhere((t) => t.id == updated.id);
    if (index != -1) {
      _tierLists[index] = updated;
      _controller.add(List.unmodifiable(_tierLists));
    }
  }

  void dispose() => _controller.close();
}