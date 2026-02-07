import 'package:flutter_riverpod/flutter_riverpod.dart';

/// هذا مكان وضع أي Provider عام مثل Firebase أو SharedPreferences
/// حاليا مجرد مثال placeholder

final firebaseProvider = Provider((ref) {
  // هنا يمكن إنشاء instance من Firebase أو أي service آخر
  return 'Firebase Instance Placeholder';
});
