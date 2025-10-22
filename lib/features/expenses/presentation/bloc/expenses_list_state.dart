part of 'expenses_list_bloc.dart';

abstract class ExpensesListState extends Equatable {
  const ExpensesListState();

  @override
  List<Object> get props => [];
}

class ExpensesListInitial extends ExpensesListState {}

class ExpensesListLoading extends ExpensesListState {}

class ExpensesListLoaded extends ExpensesListState {
  final List<Expense> expenses;

  const ExpensesListLoaded(this.expenses);

  @override
  List<Object> get props => [expenses];
}

class ExpensesListError extends ExpensesListState {
  final String message;

  const ExpensesListError(this.message);

  @override
  List<Object> get props => [message];
}
