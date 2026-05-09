import '../../data/models/vote_model.dart';

/// محرك حساب التصويت — يحسب المتوسطات والتوزيعات
class VotingEngine {
  /// حساب المتوسط المرجّح (الأصوات الأحدث أثقل)
  static double calculateWeightedAverage(List<VoteModel> votes) {
    if (votes.isEmpty) return 0;

    final now = DateTime.now();
    double weightedSum = 0;
    double totalWeight = 0;

    for (final vote in votes) {
      final ageHours = now.difference(vote.votedAt).inHours;
      // الأصوات الأحدث تحصل على وزن أكبر — تضمحل خلال 48 ساعة
      final weight = 1.0 / (1.0 + (ageHours / 48.0));

      weightedSum += VoteModel.tierToScore(vote.tierId) * weight;
      totalWeight += weight;
    }

    return weightedSum / totalWeight;
  }

  /// حساب المتوسط البسيط
  static double calculateSimpleAverage(List<VoteModel> votes) {
    if (votes.isEmpty) return 0;
    final total = votes.fold<int>(
      0,
      (sum, v) => sum + VoteModel.tierToScore(v.tierId),
    );
    return total / votes.length;
  }

  /// توزيع الأصوات كنسب مئوية لكل Tier
  static Map<String, double> getTierDistribution(List<VoteModel> votes) {
    if (votes.isEmpty) {
      return {'S': 0, 'A': 0, 'B': 0, 'C': 0, 'D': 0};
    }

    final counts = <String, int>{
      'S': 0, 'A': 0, 'B': 0, 'C': 0, 'D': 0,
    };

    for (final vote in votes) {
      counts[vote.tierId] = (counts[vote.tierId] ?? 0) + 1;
    }

    final total = votes.length.toDouble();
    return counts.map((key, value) => MapEntry(key, value / total));
  }
}
