
import 'package:my_expense_habit_app/features/expenses/data/repositories/expense_repository.dart';
import 'package:my_expense_habit_app/features/expenses/domain/entities/expense.dart';

class AddExpenseUseCase {
  final ExpenseRepository repository;

  AddExpenseUseCase(this.repository);

  Future<void> call(Expense expense) async {
    return await repository.addExpense(expense);
  }
}
