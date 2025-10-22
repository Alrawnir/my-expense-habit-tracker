import 'package:my_expense_habit_app/features/habits/data/repositories/habit_repository.dart';
import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';

// import '../../entities/habit.dart';
// // ✅ تم التحديث: المسار الصحيح
// import '../../../data/repositories/habit_repository.dart';

class GetHabitsUseCase {
  final HabitRepository repository;

  GetHabitsUseCase(this.repository);

  Future<List<Habit>> call() async {
    return await repository.getHabits();
  }
}