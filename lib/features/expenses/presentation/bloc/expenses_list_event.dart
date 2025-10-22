part of 'expenses_list_bloc.dart';

abstract class ExpensesListEvent extends Equatable {
  const ExpensesListEvent();

  @override
  List<Object> get props => [];
}

class ExpensesListStarted extends ExpensesListEvent {}

class AddExpenseToList extends ExpensesListEvent {
  final Expense expense;

  const AddExpenseToList(this.expense);

  @override
  List<Object> get props => [expense];
}
