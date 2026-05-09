import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/challenge_viewmodel.dart';
import '../../../data/models/challenge_model.dart';

/// شاشة التحديات الأسبوعية ولوحة المتصدرين
class ChallengesView extends ConsumerWidget {
  const ChallengesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final challenges = ref.watch(challengeViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D4EC6),
        title: const Text('التحديات ⚡',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: challenges.length,
        itemBuilder: (context, index) {
          final challenge = challenges[index];
          return _buildChallengeCard(context, ref, challenge);
        },
      ),
    );
  }

  Widget _buildChallengeCard(
      BuildContext context, WidgetRef ref, ChallengeModel challenge) {
    final isActive = challenge.isActive;
    final sorted = List<ChallengeParticipant>.from(challenge.participants)
      ..sort((a, b) => b.score.compareTo(a.score));

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isActive
              ? [const Color(0xFF1A1A2E), const Color(0xFF0F3460)]
              : [const Color(0xFF1A1A1A), const Color(0xFF222222)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: isActive
            ? Border.all(color: Colors.amber.withValues(alpha: 0.3))
            : Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== Header =====
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (isActive)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('نشط ⚡',
                            style: TextStyle(color: Colors.greenAccent, fontSize: 11)),
                      ),
                    if (!isActive)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('قادم',
                            style: TextStyle(color: Colors.white38, fontSize: 11)),
                      ),
                    const Spacer(),
                    Text('⏰ ${challenge.timeRemainingText}',
                        style: const TextStyle(color: Colors.white54, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 12),
                Text('${challenge.emoji} ${challenge.title}',
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(challenge.description,
                    style: const TextStyle(color: Colors.white54, fontSize: 13)),
                const SizedBox(height: 8),
                Text('👥 ${challenge.participants.length} مشارك',
                    style: const TextStyle(color: Colors.white38, fontSize: 12)),
              ],
            ),
          ),

          // ===== Leaderboard =====
          if (sorted.isNotEmpty) ...[
            const Divider(color: Colors.white10, height: 1),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('🏆 لوحة المتصدرين',
                      style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...sorted.take(5).toList().asMap().entries.map((entry) {
                    final rank = entry.key + 1;
                    final p = entry.value;
                    final medal = rank == 1 ? '🥇' : rank == 2 ? '🥈' : rank == 3 ? '🥉' : '  ';
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        children: [
                          Text(medal, style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          Text(p.userName,
                              style: TextStyle(
                                  color: rank <= 3 ? Colors.white : Colors.white54,
                                  fontWeight: rank <= 3 ? FontWeight.bold : FontWeight.normal,
                                  fontSize: 14)),
                          const Spacer(),
                          Text('${p.score} نقطة',
                              style: TextStyle(
                                  color: rank == 1 ? Colors.amber : Colors.white38,
                                  fontSize: 13)),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],

          // ===== زر المشاركة =====
          if (isActive)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(challengeViewModelProvider.notifier)
                        .joinChallenge(challenge.id, 'user123', 'أنت');
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('تم الانضمام للتحدي! 🎮')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('🎮 شارك الآن', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
