part of 'habits_list_bloc.dart';

abstract class HabitsListEvent extends Equatable {
  const HabitsListEvent();

  @override
  List<Object> get props => [];
}

class HabitsListStarted extends HabitsListEvent {}

class AddHabitToList extends HabitsListEvent {
  final Habit habit;

  const AddHabitToList(this.habit);

  @override
  List<Object> get props => [habit];
}
