import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/vote_model.dart';
import '../../../data/repositories/vote_repository.dart';
import '../../../core/utils/voting_engine.dart';

/// StateNotifier لإدارة حالة التصويت
class VoteViewModel extends StateNotifier<List<VoteModel>> {
  final VoteRepository _voteRepo;

  VoteViewModel(this._voteRepo) : super(_voteRepo.getAll());

  /// تسجيل تصويت (يستبدل التصويت السابق تلقائياً)
  void castVote({
    required String itemId,
    required String userId,
    required String tierId,
  }) {
    _voteRepo.addVote(
      itemId: itemId,
      userId: userId,
      tierId: tierId,
    );
    state = List.from(_voteRepo.getAll());
  }

  /// جلب أصوات عنصر معين
  List<VoteModel> getVotesForItem(String itemId) {
    return _voteRepo.getVotesForItem(itemId);
  }
}

/// مستودع التصويت المشترك
final voteRepositoryProvider = Provider<VoteRepository>(
  (ref) => VoteRepository(),
);

/// Riverpod provider
final voteViewModelProvider =
    StateNotifierProvider<VoteViewModel, List<VoteModel>>(
  (ref) => VoteViewModel(ref.watch(voteRepositoryProvider)),
);

/// متوسط تقييم عنصر معين (محسوب)
final itemScoreProvider = Provider.family<double, String>((ref, itemId) {
  final allVotes = ref.watch(voteViewModelProvider);
  final itemVotes = allVotes.where((v) => v.itemId == itemId).toList();
  return VotingEngine.calculateWeightedAverage(itemVotes);
});

/// توزيع الأصوات لعنصر معين
final itemDistributionProvider =
    Provider.family<Map<String, double>, String>((ref, itemId) {
  final allVotes = ref.watch(voteViewModelProvider);
  final itemVotes = allVotes.where((v) => v.itemId == itemId).toList();
  return VotingEngine.getTierDistribution(itemVotes);
});

/// عدد الأصوات لعنصر معين
final itemVoteCountProvider = Provider.family<int, String>((ref, itemId) {
  final allVotes = ref.watch(voteViewModelProvider);
  return allVotes.where((v) => v.itemId == itemId).length;
});
