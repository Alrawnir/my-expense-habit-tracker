import 'package:my_expense_habit_app/features/expenses/domain/entities/expense.dart';

abstract class ExpenseRepository {
  Future<void> addExpense(Expense expense, String userId);
  Future<List<Expense>> getExpenses(String userId);
  Future<void> deleteExpense(String id, String userId);
  
}
