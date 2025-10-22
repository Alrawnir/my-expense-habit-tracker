import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_expense_habit_app/core/constants/hive_constants.dart';

class HiveConfig {
  static Future<void> init() async {
    await Hive.initFlutter();
    // يمكنك تسجيل الأنواع هنا لاحقًا إذا استخدمت `HiveType`
    // Hive.registerAdapter(...);

    // افتح الصناديق (Boxes) التي سنستخدمها
    await Hive.openBox(HiveConstants.userBox);
    await Hive.openBox(HiveConstants.expensesBox);
    await Hive.openBox(HiveConstants.habitsBox);
  }
}