import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/progress_viewmodel.dart';
import '../../../data/models/badge_model.dart';

/// شاشة الملف الشخصي — الشارات والمستويات
class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D4EC6),
        title: const Text('ملفي الشخصي',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ===== بطاقة المستوى =====
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Colors.amber.shade400, Colors.orange.shade600],
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '${progress.level}',
                          style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('المستوى ${progress.level}',
                              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text('${progress.totalPoints} نقطة',
                              style: const TextStyle(color: Colors.amber, fontSize: 14)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress.progressToNext,
                    backgroundColor: Colors.white10,
                    valueColor: const AlwaysStoppedAnimation(Colors.amber),
                    minHeight: 10,
                  ),
                ),
                const SizedBox(height: 8),
                Text('${(progress.progressToNext * 100).toInt()}% → المستوى ${progress.level + 1}',
                    style: const TextStyle(color: Colors.white38, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // ===== الإحصائيات =====
          Row(
            children: [
              _statCard('🗳️', '${progress.totalVotes}', 'تصويت'),
              const SizedBox(width: 8),
              _statCard('📋', '${progress.totalLists}', 'قائمة'),
              const SizedBox(width: 8),
              _statCard('💬', '${progress.totalMessages}', 'رسالة'),
            ],
          ),
          const SizedBox(height: 24),
          const Text('الشارات',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          // ===== شبكة الشارات =====
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, childAspectRatio: 0.85, crossAxisSpacing: 10, mainAxisSpacing: 10,
            ),
            itemCount: BadgeModel.allBadges.length,
            itemBuilder: (context, index) {
              final badge = BadgeModel.allBadges[index];
              final isEarned = progress.earnedBadges.contains(badge.type);
              return Container(
                decoration: BoxDecoration(
                  color: isEarned ? const Color(0xFF1E1E2E) : const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(12),
                  border: isEarned
                      ? Border.all(color: Colors.amber.withValues(alpha: 0.5))
                      : Border.all(color: Colors.white10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(isEarned ? badge.emoji : '🔒', style: const TextStyle(fontSize: 32)),
                    const SizedBox(height: 6),
                    Text(badge.title,
                        style: TextStyle(color: isEarned ? Colors.white : Colors.white30, fontSize: 12, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 2),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(badge.description,
                          style: TextStyle(color: isEarned ? Colors.white54 : Colors.white12, fontSize: 9),
                          textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _statCard(String emoji, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: const Color(0xFF1E1E2E), borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: Colors.white38, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
