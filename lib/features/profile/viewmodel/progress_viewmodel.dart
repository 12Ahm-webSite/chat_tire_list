import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/badge_model.dart';
import '../../../data/models/user_progress_model.dart';

/// محرك التقدم والشارات
class ProgressViewModel extends StateNotifier<UserProgressModel> {
  ProgressViewModel()
      : super(UserProgressModel(odei: 'user123'));

  /// تسجيل تصويت جديد
  void recordVote() {
    final isNight = DateTime.now().hour >= 0 && DateTime.now().hour < 5;
    state = state.copyWith(
      totalVotes: state.totalVotes + 1,
      hasNightVote: state.hasNightVote || isNight,
      earnedBadges: _checkBadges(
        state.totalVotes + 1,
        state.totalLists,
        state.totalMessages,
        state.accurateVotes,
        state.hasNightVote || isNight,
      ),
    );
  }

  /// تسجيل إنشاء قائمة
  void recordListCreated() {
    state = state.copyWith(
      totalLists: state.totalLists + 1,
      earnedBadges: _checkBadges(
        state.totalVotes,
        state.totalLists + 1,
        state.totalMessages,
        state.accurateVotes,
        state.hasNightVote,
      ),
    );
  }

  /// تسجيل إرسال رسالة
  void recordMessage() {
    state = state.copyWith(
      totalMessages: state.totalMessages + 1,
      earnedBadges: _checkBadges(
        state.totalVotes,
        state.totalLists,
        state.totalMessages + 1,
        state.accurateVotes,
        state.hasNightVote,
      ),
    );
  }

  /// تسجيل تصويت دقيق (تطابق مع الأغلبية)
  void recordAccurateVote() {
    state = state.copyWith(
      accurateVotes: state.accurateVotes + 1,
      earnedBadges: _checkBadges(
        state.totalVotes,
        state.totalLists,
        state.totalMessages,
        state.accurateVotes + 1,
        state.hasNightVote,
      ),
    );
  }

  /// التحقق من الشارات المستحقة
  List<BadgeType> _checkBadges(
    int votes,
    int lists,
    int messages,
    int accurate,
    bool nightVote,
  ) {
    final badges = <BadgeType>[];
    if (votes >= 1) badges.add(BadgeType.beginner);
    if (votes >= 50) badges.add(BadgeType.voter);
    if (votes >= 200) badges.add(BadgeType.expert);
    if (lists >= 5) badges.add(BadgeType.listMaker);
    if (accurate >= 10) badges.add(BadgeType.influencer);
    if (messages >= 100) badges.add(BadgeType.chatty);
    if (nightVote) badges.add(BadgeType.nightOwl);
    return badges;
  }
}

final progressViewModelProvider =
    StateNotifierProvider<ProgressViewModel, UserProgressModel>(
  (ref) => ProgressViewModel(),
);

/// عدد الشارات الجديدة (غير مشاهدة)
final newBadgesCountProvider = Provider<int>((ref) {
  final progress = ref.watch(progressViewModelProvider);
  return progress.earnedBadges.length;
});
