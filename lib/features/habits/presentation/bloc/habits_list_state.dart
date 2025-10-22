part of 'habits_list_bloc.dart';

abstract class HabitsListState extends Equatable {
  const HabitsListState();

  @override
  List<Object> get props => [];
}

class HabitsListInitial extends HabitsListState {}

class HabitsListLoading extends HabitsListState {}

class HabitsListLoaded extends HabitsListState {
  final List<Habit> habits;

  const HabitsListLoaded(this.habits);

  @override
  List<Object> get props => [habits];
}

class HabitsListError extends HabitsListState {
  final String message;

  const HabitsListError(this.message);

  @override
  List<Object> get props => [message];
}
