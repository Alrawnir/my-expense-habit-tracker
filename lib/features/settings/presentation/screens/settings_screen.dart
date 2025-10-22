import 'package:flutter/material.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart'; // ✅ استيراد الترجمة
import '../screens/goal_setup_screen.dart'; // ✅ استيراد شاشة إعداد الأهداف
import '../screens/goal_list_screen.dart'; // ✅ استيراد شاشة عرض الأهداف

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ تم التحديث: استخدام AppLocalizations
    final l10n = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: TextDirection.rtl, // ✅ دعم اللغة العربية
      child: Scaffold(
        appBar: AppBar(
          title: Text('الإعدادات'), // ✅ يمكنك إضافة ترجمة لاحقًا
        ),
        body: ListView(
          children: [
            ListTile(
              leading: const Icon(Icons.flag),
              title: Text('تحديد الأهداف'), // ✅ يمكنك إضافة ترجمة لاحقًا
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const GoalSetupScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: Text('عرض الأهداف'), // ✅ يمكنك إضافة ترجمة لاحقًا
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const GoalListScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
