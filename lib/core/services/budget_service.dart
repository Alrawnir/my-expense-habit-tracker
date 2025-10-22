import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../features/expenses/domain/entities/expense.dart'; // ✅ استيراد الكيان Expense
import '../../features/settings/domain/entities/goal.dart'; // ✅ استيراد الكيان Goal

class BudgetService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  // ✅ دالة لحساب المصروفات ومقارنةها مع الميزانية
  static Future<void> checkBudget(
    List<Expense> expenses,
    List<Goal> goals,
  ) async {
    // ✅ إيجاد الميزانية من الأهداف
    final budgetGoal = goals.firstWhere(
      (goal) => goal.type == 'budget',
      orElse: () => Goal(
        id: '',
        title: '',
        targetValue: 0,
        type: 'budget',
        unit: 'month',
        progress: 0,
      ),
    );

    if (budgetGoal.id.isEmpty) {
      return; // ✅ لا توجد ميزانية محددة
    }

    // ✅ حساب مجموع المصروفات في الشهر الحالي
    final now = DateTime.now();
    final currentMonthExpenses = expenses.where((expense) {
      return expense.date.year == now.year && expense.date.month == now.month;
    }).fold<double>(0, (sum, expense) => sum + expense.amount);

    // ✅ مقارنة المصروفات مع الميزانية
    if (currentMonthExpenses > budgetGoal.targetValue) {
      // ✅ إرسال إشعار بتجاوز الميزانية
      const AndroidNotificationDetails androidPlatformChannelSpecifics =
          AndroidNotificationDetails(
        'budget_channel_id', // id
        'Budget Alerts', // title
        channelDescription: 'Alerts for budget overruns',
        importance: Importance.max,
        priority: Priority.high,
        ticker: 'Ticker',
        color: Color(0xFFFF0000), // ✅ لون أحمر للتنبيهات
      );
      const NotificationDetails platformChannelSpecifics =
          NotificationDetails(android: androidPlatformChannelSpecifics);

      await _notifications.show(
        2, // id
        'تجاوز الميزانية', // title
        'لقد تجاوزت ميزانيتك الشهرية! 😬', // body
        platformChannelSpecifics,
      );
    }
  }
}