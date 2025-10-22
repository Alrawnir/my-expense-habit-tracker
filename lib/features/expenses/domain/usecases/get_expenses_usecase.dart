
import 'package:my_expense_habit_app/features/expenses/data/repositories/expense_repository.dart';
import 'package:my_expense_habit_app/features/expenses/domain/entities/expense.dart';

class GetExpensesUseCase {
  final ExpenseRepository repository;

  GetExpensesUseCase(this.repository);

  Future<List<Expense>> call() async {
    return await repository.getExpenses();
  }
}
