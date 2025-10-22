import 'package:flutter/material.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart'; // ✅ استيراد الترجمة
import '../../domain/entities/goal.dart'; // ✅ استيراد الكيان Goal

class GoalListScreen extends StatelessWidget {
  const GoalListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ تم التحديث: استخدام AppLocalizations
    final l10n = AppLocalizations.of(context)!;

    // ✅ مثال على أهداف مُستلمة من قاعدة البيانات (Firebase أو Hive)
    final List<Goal> goals = [
      Goal(
        id: '1',
        title: 'توفير 50RS في أسبوع',
        targetValue: 50,
        type: 'savings',
        unit: 'week',
        progress: 25, // ✅ التقدم الحالي
      ),
      Goal(
        id: '2',
        title: 'ممارسة الرياضة 10 مرات في الشهر',
        targetValue: 10,
        type: 'habit',
        unit: 'month',
        progress: 7, // ✅ التقدم الحالي
      ),
    ];

    return Directionality(
      textDirection: TextDirection.rtl, // ✅ دعم اللغة العربية
      child: Scaffold(
        appBar: AppBar(
          title: Text('عرض الأهداف'), // ✅ يمكنك إضافة ترجمة لاحقًا
        ),
        body: ListView.builder(
          itemCount: goals.length,
          itemBuilder: (context, index) {
            final goal = goals[index];
            final progressPercentage = (goal.progress / goal.targetValue) * 100;

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: progressPercentage / 100,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        goal.type == 'savings' ? Colors.green : Colors.blue, // ✅ لون حسب النوع
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${progressPercentage.toStringAsFixed(2)}%', // ✅ عرض النسبة
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}