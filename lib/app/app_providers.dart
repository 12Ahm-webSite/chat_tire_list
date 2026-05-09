import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ══════════════════════════════════════════════════════
/// App Providers — مركزية إدارة الحالة العامة
/// ══════════════════════════════════════════════════════

/// المستخدم الحالي — حالياً hardcoded، يُستبدل بـ Firebase Auth لاحقاً
final currentUserIdProvider = Provider<String>((ref) => 'user123');

/// اسم المستخدم الحالي
final currentUserNameProvider = Provider<String>((ref) => 'أنت');