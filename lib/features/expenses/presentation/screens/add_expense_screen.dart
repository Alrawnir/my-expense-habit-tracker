import 'package:flutter/material.dart';
import 'package:my_expense_habit_app/features/expenses/domain/entities/expense.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart';


class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedCategory = 'catFood';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.addExpense)),
        body: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(labelText: l10n.title),
                  validator: (value) =>
                      value?.isEmpty == true ? l10n.errTitleRequired : null,
                  onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
                ),
                TextFormField(
                  controller: _amountController,
                  decoration: InputDecoration(labelText: l10n.amount),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value?.isEmpty == true) return l10n.errAmountRequired;
                    if (double.tryParse(value!) == null) {
                      return l10n.errInvalidAmount;
                    }
                    return null;
                  },
                  onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
                ),
                const SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: InputDecoration(labelText: l10n.category),
                  items: [
                    DropdownMenuItem(
                        value: 'catFood', child: Text(l10n.catFood)),
                    DropdownMenuItem(
                        value: 'catTransport', child: Text(l10n.catTransport)),
                    DropdownMenuItem(
                        value: 'catEntertainment',
                        child: Text(l10n.catEntertainment)),
                  ],
                  onChanged: (value) =>
                      setState(() => _selectedCategory = value!),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final expense = Expense(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        title: _titleController.text,
                        amount: double.parse(_amountController.text),
                        date: DateTime.now(),
                        category: _selectedCategory,
                         description: _titleController.text,
                      );
                      Navigator.pop(context, expense); // ← إرجاع القيمة
                    }
                  },
                  child: Text(l10n.add),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
