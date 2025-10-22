import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';

abstract class HabitRepository {
  Future<void> addHabit(Habit habit, String userId);
  Future<List<Habit>> getHabits(String userId);
  Future<void> deleteHabit(String id, String userId);
  Future<void> updateHabit(Habit habit, String userId);
}