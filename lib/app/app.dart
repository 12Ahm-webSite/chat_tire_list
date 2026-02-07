import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import 'app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // اسم التطبيق
      title: 'Chat Tier List',

      // إزالة الشريط
      debugShowCheckedModeBanner: false,

      // الثيم الأساسي (فيه Tajawal)
      theme: AppTheme.lightTheme,

      // دعم الوضع الداكن لاحقًا (اختياري لكن ذكي)
      // darkTheme: AppTheme.darkTheme,

      // استخدام الثيم حسب النظام
      themeMode: ThemeMode.system,

      // الراوتر
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: AppRouter.home,
    );
  }
}
