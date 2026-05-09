/// نموذج التصويت — يسجل تقييم مستخدم واحد لعنصر واحد
class VoteModel {
  final String id;
  final String itemId;
  final String userId;
  final String tierId; // الدرجة المختارة (S / A / B / C / D)
  final DateTime votedAt;

  VoteModel({
    required this.id,
    required this.userId,
    required this.itemId,
    required this.tierId,
    required this.votedAt,
  });

  /// تحويل الـ Tier إلى قيمة رقمية
  static int tierToScore(String tierId) {
    switch (tierId) {
      case 'S':
        return 5;
      case 'A':
        return 4;
      case 'B':
        return 3;
      case 'C':
        return 2;
      case 'D':
        return 1;
      default:
        return 0;
    }
  }

  /// تحويل النتيجة الرقمية إلى حرف Tier
  static String scoreToTier(double score) {
    if (score >= 4.5) return 'S';
    if (score >= 3.5) return 'A';
    if (score >= 2.5) return 'B';
    if (score >= 1.5) return 'C';
    return 'D';
  }

  factory VoteModel.fromMap(Map<String, dynamic> map) {
    return VoteModel(
      id: map['id'],
      itemId: map['itemId'],
      userId: map['userId'],
      tierId: map['tierId'],
      votedAt: DateTime.parse(map['votedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'itemId': itemId,
      'userId': userId,
      'tierId': tierId,
      'votedAt': votedAt.toIso8601String(),
    };
  }
}
