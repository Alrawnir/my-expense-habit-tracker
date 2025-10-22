import 'package:flutter/material.dart';
import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart';


class AddHabitScreen extends StatefulWidget {
  const AddHabitScreen({super.key});

  @override
  State<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  int _frequency = 3;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.addHabit)),
        body: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: l10n.habitName),
                  validator: (v) => v?.isEmpty == true ? 'الاسم مطلوب' : null,
                ),
                TextFormField(
                  controller: _descController,
                  decoration: InputDecoration(labelText: l10n.description),
                ),
                const SizedBox(height: 20),
                Text('عدد المرات في الأسبوع: $_frequency'),
                Slider(
                  value: _frequency.toDouble(),
                  min: 1,
                  max: 7,
                  divisions: 6,
                  onChanged: (v) => setState(() => _frequency = v.toInt()),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final habit = Habit(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        name: _nameController.text,
                        description: _descController.text,
                        targetFrequency: _frequency,
                        isCompleted: false,
                        createdAt: DateTime.now(),
                      );
                      Navigator.pop(context, habit);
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
