import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';
import 'package:my_expense_habit_app/features/habits/data/repositories/habit_repository.dart';

class HabitRepositoryImpl implements HabitRepository {
  static const String _boxName = 'habits';

  @override
  Future<List<Habit>> getHabits() async {
    final box = Hive.box<Habit>(_boxName);
    return box.values.toList();
  }

  @override
  Future<void> addHabit(Habit habit) async {
    final box = Hive.box<Habit>(_boxName);
    await box.add(habit);
  }
  @override
Future<void> updateHabit(Habit habit) async {
  final box = Hive.box<Habit>(_boxName);
  // نبحث عن العادة بنفس الـ id (لأن لدينا id فريد)
  final index = box.values.toList().indexWhere((h) => h.id == habit.id);
  if (index != -1) {
    await box.putAt(index, habit);
  }
}
  
}

