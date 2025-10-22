import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/habit.dart';
import '../../domain/usecases/add_habit_usecase.dart';
import '../../domain/usecases/get_habits_usecase.dart';

part 'habits_list_event.dart';
part 'habits_list_state.dart';

class HabitsListBloc extends Bloc<HabitsListEvent, HabitsListState> {
  final GetHabitsUseCase getHabitsUseCase;
  final AddHabitUseCase addHabitUseCase;

  HabitsListBloc({
    required this.getHabitsUseCase,
    required this.addHabitUseCase,
  }) : super(HabitsListInitial()) {
    on<HabitsListStarted>((event, emit) async {
      emit(HabitsListLoading());
      try {
        final habits = await getHabitsUseCase();
        emit(HabitsListLoaded(habits));
      } catch (e) {
        emit(HabitsListError(e.toString()));
      }
    });

    on<AddHabitToList>((event, emit) async {
      if (state is HabitsListLoaded) {
        final currentState = state as HabitsListLoaded;
        try {
          await addHabitUseCase(event.habit);
          final updated = [...currentState.habits, event.habit];
          emit(HabitsListLoaded(updated));
        } catch (e) {
          emit(HabitsListError(e.toString()));
        }
      }
    });
  }
}
