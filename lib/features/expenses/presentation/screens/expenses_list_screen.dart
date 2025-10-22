// lib/features/expenses/presentation/screens/expenses_list_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_expense_habit_app/features/expenses/domain/entities/expense.dart';
import 'package:my_expense_habit_app/features/expenses/presentation/bloc/expenses_bloc.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart';
import 'add_expense_screen.dart';

class ExpensesListScreen extends StatelessWidget {
  const ExpensesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // تأكد من تحميل أحدث البيانات عند دخول الشاشة
    context.read<ExpensesBloc>().add(const ExpensesStarted());

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expenses)),
      body: BlocBuilder<ExpensesBloc, ExpensesState>(
        builder: (context, state) {
          if (state is ExpensesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ExpensesError) {
            return Center(child: Text('خطأ: ${state.message}'));
          }

          if (state is ExpensesLoaded) {
            final expenses = state.expenses;
            if (expenses.isEmpty) {
              return Center(child: Text(l10n.noExpenses));
            }

            return ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                final expense = expenses[index];
                return ListTile(
                  title: Text(expense.category ?? l10n.uncategorized),
                  subtitle: Text(expense.description ?? ''),
                  trailing: Text(
                    '${expense.amount.toStringAsFixed(2)} ${l10n.currency}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  leading: const Icon(Icons.attach_money, color: Colors.green),
                );
              },
            );
          }

          return const Center(child: Text('...'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final Expense? expense = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
          );
          if (expense != null) {
            // إرسال الحدث إلى BLoC لإضافة المصروف وتحديث القائمة
            context.read<ExpensesBloc>().add(AddExpense(expense));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
