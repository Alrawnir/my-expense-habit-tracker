import 'package:my_expense_habit_app/features/habits/data/repositories/habit_repository.dart';
import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';

// import '../../entities/habit.dart';
// // ✅ تم التحديث: المسار الصحيح
// import '../../../data/repositories/habit_repository.dart';

class AddHabitUseCase {
  final HabitRepository repository;

  AddHabitUseCase(this.repository);

  Future<void> call(Habit habit) async {
    return await repository.addHabit(habit);
  }
}
