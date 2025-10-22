part of 'expenses_bloc.dart';

abstract class ExpensesEvent extends Equatable {
  const ExpensesEvent();
}

class ExpensesStarted extends ExpensesEvent {
  const ExpensesStarted();
  @override
  List<Object?> get props => [];
}

class AddExpense extends ExpensesEvent {
  final Expense expense;
  const AddExpense(this.expense);
  @override
  List<Object?> get props => [expense];
}
