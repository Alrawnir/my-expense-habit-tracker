part of 'habits_bloc.dart';

abstract class HabitsEvent extends Equatable {
  const HabitsEvent();
}

class HabitsStarted extends HabitsEvent {
  const HabitsStarted();
  @override
  List<Object?> get props => [];
}

class AddHabit extends HabitsEvent {
  final Habit habit;
  const AddHabit(this.habit);
  @override
  List<Object?> get props => [habit];
}
class UpdateHabit extends HabitsEvent {
  final Habit habit;
  const UpdateHabit(this.habit);
  @override
  List<Object?> get props => [habit];
}
