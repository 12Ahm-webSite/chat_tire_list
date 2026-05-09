import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/tier_repository.dart';

/// ══════════════════════════════════════════════════════
/// Repository Providers — مركزية إدارة المستودعات
/// ══════════════════════════════════════════════════════
/// حالياً: in-memory (بدون Firebase)
/// للتبديل إلى Firebase لاحقاً:
///   1. أنشئ FirebaseTierRepository implements TierRepository
///   2. غيّر الـ Provider هنا فقط
/// ══════════════════════════════════════════════════════

final tierRepositoryProvider = Provider<TierRepository>(
  (ref) => TierRepository(),
);

// ChatRepository و VoteRepository معرّفين في ViewModels الخاصة بهم
// يمكن نقلهم هنا لاحقاً للتوحيد

/// Placeholder لـ Firebase — جاهز للربط
/// TODO: بعد تشغيل `flutterfire configure`:
///   1. أضف firebase_core و cloud_firestore في pubspec.yaml
///   2. استبدل هذا الـ Provider بـ FirebaseFirestore.instance
///   3. أنشئ Repository implementations تستخدم Firestore
final firebasePlaceholderProvider = Provider<String>((ref) {
  return 'Firebase not configured — using local storage';
});
