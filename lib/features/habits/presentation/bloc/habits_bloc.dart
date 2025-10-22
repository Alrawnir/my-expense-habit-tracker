import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_expense_habit_app/features/habits/data/repositories/habit_repository_impl.dart';
import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';

part 'habits_event.dart';
part 'habits_state.dart';

class HabitsBloc extends Bloc<HabitsEvent, HabitsState> {
  final HabitRepositoryImpl repository;

  HabitsBloc({required this.repository}) : super(HabitsInitial()) {
    on<HabitsStarted>((event, emit) async {
      emit(HabitsLoading());
      try {
        final habits = await repository.getHabits();
        emit(HabitsLoaded(habits));
      } catch (e) {
        emit(HabitsError(e.toString()));
      }
    });

    on<AddHabit>((event, emit) async {
      try {
        await repository.addHabit(event.habit);
        final updated = await repository.getHabits();
        emit(HabitsLoaded(updated));
      } catch (e) {
        emit(HabitsError(e.toString()));
      }
    });
    on<UpdateHabit>((event, emit) async {
      try {
        // نستخدم repository لحفظ التحديث
        await repository.updateHabit(event.habit);
        // نعيد تحميل القائمة كاملة (لأننا لا نستخدم key)
        final updated = await repository.getHabits();
        emit(HabitsLoaded(updated));
      } catch (e) {
        emit(HabitsError(e.toString()));
      }
    });
  }
}
