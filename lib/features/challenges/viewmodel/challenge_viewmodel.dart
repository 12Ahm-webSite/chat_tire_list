import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/challenge_model.dart';

/// ViewModel للتحديات الأسبوعية
class ChallengeViewModel extends StateNotifier<List<ChallengeModel>> {
  ChallengeViewModel() : super(_sampleChallenges);

  /// المشاركة في تحدي
  void joinChallenge(String challengeId, String userId, String userName) {
    state = [
      for (final c in state)
        if (c.id == challengeId)
          ChallengeModel(
            id: c.id,
            title: c.title,
            description: c.description,
            emoji: c.emoji,
            startDate: c.startDate,
            endDate: c.endDate,
            tierListTemplateId: c.tierListTemplateId,
            participants: [
              ...c.participants,
              ChallengeParticipant(odei: userId, userName: userName),
            ],
          )
        else
          c,
    ];
  }

  /// تحديث نقاط مشارك
  void updateScore(String challengeId, String odei, int addPoints) {
    state = [
      for (final c in state)
        if (c.id == challengeId)
          ChallengeModel(
            id: c.id,
            title: c.title,
            description: c.description,
            emoji: c.emoji,
            startDate: c.startDate,
            endDate: c.endDate,
            tierListTemplateId: c.tierListTemplateId,
            participants: [
              for (final p in c.participants)
                if (p.odei == odei)
                  ChallengeParticipant(
                    odei: p.odei,
                    userName: p.userName,
                    score: p.score + addPoints,
                    totalVotes: p.totalVotes + 1,
                  )
                else
                  p,
            ],
          )
        else
          c,
    ];
  }

  /// التحدي النشط حالياً
  ChallengeModel? get activeChallenge {
    try {
      return state.firstWhere((c) => c.isActive);
    } catch (_) {
      return null;
    }
  }
}

/// بيانات تجريبية
final _sampleChallenges = [
  ChallengeModel(
    id: 'ch1',
    title: 'أفضل مطاعم البرجر',
    description: 'صنّف أفضل 10 مطاعم برجر في مدينتك',
    emoji: '🍔',
    startDate: DateTime.now().subtract(const Duration(days: 2)),
    endDate: DateTime.now().add(const Duration(days: 5)),
    participants: [
      const ChallengeParticipant(odei: 'u1', userName: 'أحمد', score: 340, totalVotes: 8),
      const ChallengeParticipant(odei: 'u2', userName: 'سارة', score: 280, totalVotes: 7),
      const ChallengeParticipant(odei: 'u3', userName: 'خالد', score: 210, totalVotes: 6),
    ],
  ),
  ChallengeModel(
    id: 'ch2',
    title: 'أفضل أفلام 2025',
    description: 'رتّب أفلام هذا العام حسب تقييمك',
    emoji: '🎬',
    startDate: DateTime.now().add(const Duration(days: 5)),
    endDate: DateTime.now().add(const Duration(days: 12)),
  ),
];

final challengeViewModelProvider =
    StateNotifierProvider<ChallengeViewModel, List<ChallengeModel>>(
  (ref) => ChallengeViewModel(),
);

final activeChallengeProvider = Provider<ChallengeModel?>((ref) {
  final vm = ref.read(challengeViewModelProvider.notifier);
  return vm.activeChallenge;
});
