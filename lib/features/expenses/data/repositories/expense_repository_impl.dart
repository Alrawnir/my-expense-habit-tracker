import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_expense_habit_app/features/expenses/domain/entities/expense.dart';
import 'package:my_expense_habit_app/features/expenses/data/repositories/expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  @override
  Future<void> addExpense(Expense expense) async {
    final box = Hive.box<Expense>('expenses');
    await box.add(expense); // ✅ هذا يخزن في Hive
  }

  @override
  Future<List<Expense>> getExpenses() async {
    final box = Hive.box<Expense>('expenses');
    return box.values.toList(); // ✅ هذا يقرأ من Hive
  }
}
