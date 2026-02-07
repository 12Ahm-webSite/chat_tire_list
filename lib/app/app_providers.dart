import 'package:flutter_riverpod/flutter_riverpod.dart';

/// هنا نضع جميع Providers العامة للتطبيق
/// مثل:
/// - currentUserProvider
/// - tierListProvider
/// - chatProvider
/// حتى يسهل إدارتها لاحقًا

final exampleProvider = Provider<String>((ref) {
  return "Hello from provider";
});
// يمكن إضافة المزيد من Providers هنا حسب الحاجة