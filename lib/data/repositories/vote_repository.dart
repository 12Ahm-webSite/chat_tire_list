import 'dart:async';
import '../models/vote_model.dart';
import 'package:uuid/uuid.dart';

/// مستودع التصويت — مع دعم البث اللحظي (Streams)
class VoteRepository {
  final List<VoteModel> _votes = [];
  final _uuid = const Uuid();
  final _controller = StreamController<List<VoteModel>>.broadcast();

  Stream<List<VoteModel>> get votesStream => _controller.stream;

  VoteModel addVote({
    required String itemId,
    required String userId,
    required String tierId,
  }) {
    _votes.removeWhere((v) => v.itemId == itemId && v.userId == userId);
    final vote = VoteModel(
      id: _uuid.v4(),
      itemId: itemId,
      userId: userId,
      tierId: tierId,
      votedAt: DateTime.now(),
    );
    _votes.add(vote);
    _controller.add(List.unmodifiable(_votes));
    return vote;
  }

  List<VoteModel> getVotesForItem(String itemId) =>
      _votes.where((v) => v.itemId == itemId).toList();

  VoteModel? getUserVoteForItem(String itemId, String userId) {
    try {
      return _votes.firstWhere(
          (v) => v.itemId == itemId && v.userId == userId);
    } catch (_) {
      return null;
    }
  }

  List<VoteModel> getAll() => List.unmodifiable(_votes);
  void dispose() => _controller.close();
}
