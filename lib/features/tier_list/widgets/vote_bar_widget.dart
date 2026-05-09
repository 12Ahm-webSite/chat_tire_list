import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/vote_viewmodel.dart';
import '../../../core/constants/colors.dart';

/// شريط توزيع الأصوات — يعرض نسبة كل Tier بالألوان
class VoteBarWidget extends ConsumerWidget {
  final String itemId;

  const VoteBarWidget({super.key, required this.itemId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final distribution = ref.watch(itemDistributionProvider(itemId));
    final voteCount = ref.watch(itemVoteCountProvider(itemId));
    final score = ref.watch(itemScoreProvider(itemId));

    if (voteCount == 0) {
      return Container(
        padding: const EdgeInsets.all(12),
        child: const Text(
          'لا توجد أصوات بعد',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // ===== معلومات التصويت =====
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              Text(
                '$voteCount صوت',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: _tierColor(
                    score >= 4.5 ? 'S' : score >= 3.5 ? 'A' : score >= 2.5 ? 'B' : score >= 1.5 ? 'C' : 'D',
                  ).withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'المتوسط: ${score.toStringAsFixed(1)}',
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ],
          ),
        ),

        // ===== شريط التوزيع =====
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          height: 20,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: ['S', 'A', 'B', 'C', 'D']
                .where((tier) => (distribution[tier] ?? 0) > 0)
                .map((tier) {
              final percentage = distribution[tier] ?? 0;
              return Expanded(
                flex: (percentage * 100).round().clamp(1, 100),
                child: Container(
                  color: _tierColor(tier),
                  alignment: Alignment.center,
                  child: percentage >= 0.15
                      ? Text(
                          tier,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : null,
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Color _tierColor(String tier) {
    switch (tier) {
      case 'S': return AppColors.tierS;
      case 'A': return AppColors.tierA;
      case 'B': return AppColors.tierB;
      case 'C': return AppColors.tierC;
      case 'D': return AppColors.tierD;
      default: return Colors.grey;
    }
  }
}
