/// أنواع الشارات المتاحة
enum BadgeType {
  beginner,       // المبتدئ — أول تصويت
  voter,          // المُقيّم — 50 تصويت
  expert,         // الخبير — 200 تصويت
  listMaker,      // صانع القوائم — 5 قوائم
  influencer,     // المؤثر — 10 تطابقات مع النتيجة النهائية
  chatty,         // الثرثار — 100 رسالة
  nightOwl,       // الساهر — تصويت بعد منتصف الليل
}

/// نموذج الشارة
class BadgeModel {
  final BadgeType type;
  final String title;
  final String description;
  final String emoji;
  final int requiredCount;

  const BadgeModel({
    required this.type,
    required this.title,
    required this.description,
    required this.emoji,
    required this.requiredCount,
  });

  /// جميع الشارات المتاحة
  static const List<BadgeModel> allBadges = [
    BadgeModel(
      type: BadgeType.beginner,
      title: 'المبتدئ',
      description: 'أول تصويت لك!',
      emoji: '🥉',
      requiredCount: 1,
    ),
    BadgeModel(
      type: BadgeType.voter,
      title: 'المُقيّم',
      description: 'أكملت 50 تصويت',
      emoji: '🥈',
      requiredCount: 50,
    ),
    BadgeModel(
      type: BadgeType.expert,
      title: 'الخبير',
      description: 'أكملت 200 تصويت',
      emoji: '🥇',
      requiredCount: 200,
    ),
    BadgeModel(
      type: BadgeType.listMaker,
      title: 'صانع القوائم',
      description: 'أنشأت 5 قوائم',
      emoji: '📋',
      requiredCount: 5,
    ),
    BadgeModel(
      type: BadgeType.influencer,
      title: 'المؤثر',
      description: 'تصويتاتك تطابقت مع النتيجة 10 مرات',
      emoji: '🎯',
      requiredCount: 10,
    ),
    BadgeModel(
      type: BadgeType.chatty,
      title: 'الثرثار',
      description: 'أرسلت 100 رسالة',
      emoji: '💬',
      requiredCount: 100,
    ),
    BadgeModel(
      type: BadgeType.nightOwl,
      title: 'الساهر',
      description: 'صوّت بعد منتصف الليل',
      emoji: '🌙',
      requiredCount: 1,
    ),
  ];
}
