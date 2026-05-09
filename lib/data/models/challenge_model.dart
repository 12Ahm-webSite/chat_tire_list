/// نموذج التحدي الأسبوعي
class ChallengeModel {
  final String id;
  final String title;
  final String description;
  final String emoji;
  final DateTime startDate;
  final DateTime endDate;
  final String tierListTemplateId;
  final List<ChallengeParticipant> participants;

  ChallengeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.startDate,
    required this.endDate,
    this.tierListTemplateId = '',
    this.participants = const [],
  });

  bool get isActive =>
      DateTime.now().isAfter(startDate) && DateTime.now().isBefore(endDate);

  Duration get timeRemaining => endDate.difference(DateTime.now());

  String get timeRemainingText {
    final d = timeRemaining;
    if (d.isNegative) return 'انتهى';
    if (d.inDays > 0) return '${d.inDays} يوم ${d.inHours % 24} ساعة';
    if (d.inHours > 0) return '${d.inHours} ساعة';
    return '${d.inMinutes} دقيقة';
  }
}

/// مشارك في التحدي
class ChallengeParticipant {
  final String odei;
  final String userName;
  final int score;
  final int totalVotes;

  const ChallengeParticipant({
    required this.odei,
    required this.userName,
    this.score = 0,
    this.totalVotes = 0,
  });
}
