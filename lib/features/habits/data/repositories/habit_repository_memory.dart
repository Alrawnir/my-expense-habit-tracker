import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';
import 'package:my_expense_habit_app/features/habits/data/repositories/habit_repository.dart';

class HabitRepositoryImpl implements HabitRepository {
  final List<Habit> _habits = [];

  @override
  Future<List<Habit>> getHabits() async {
    // نُعيد نسخة جديدة من القائمة لضمان أن BlocBuilder يكتشف التغيير
    return List<Habit>.from(_habits);
  }

  @override
  Future<void> addHabit(Habit habit) async {
    _habits.add(habit);
  }
}
