import 'badge_model.dart';

/// نموذج تقدّم المستخدم
class UserProgressModel {
  final String odei;
  final int totalVotes;
  final int totalLists;
  final int totalMessages;
  final int accurateVotes; // تصويتات تطابقت مع الأغلبية
  final bool hasNightVote;
  final List<BadgeType> earnedBadges;

  UserProgressModel({
    required this.odei,
    this.totalVotes = 0,
    this.totalLists = 0,
    this.totalMessages = 0,
    this.accurateVotes = 0,
    this.hasNightVote = false,
    this.earnedBadges = const [],
  });

  /// المستوى الحالي (كل 20 صوت = مستوى)
  int get level => (totalVotes / 20).floor() + 1;

  /// التقدم نحو المستوى التالي (0.0 → 1.0)
  double get progressToNext => (totalVotes % 20) / 20.0;

  /// إجمالي النقاط
  int get totalPoints => totalVotes * 10 + totalMessages + totalLists * 50;

  UserProgressModel copyWith({
    int? totalVotes,
    int? totalLists,
    int? totalMessages,
    int? accurateVotes,
    bool? hasNightVote,
    List<BadgeType>? earnedBadges,
  }) {
    return UserProgressModel(
      odei: odei,
      totalVotes: totalVotes ?? this.totalVotes,
      totalLists: totalLists ?? this.totalLists,
      totalMessages: totalMessages ?? this.totalMessages,
      accurateVotes: accurateVotes ?? this.accurateVotes,
      hasNightVote: hasNightVote ?? this.hasNightVote,
      earnedBadges: earnedBadges ?? this.earnedBadges,
    );
  }
}
