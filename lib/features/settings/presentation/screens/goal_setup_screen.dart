import 'package:flutter/material.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart'; // ✅ استيراد الترجمة
import '../../domain/entities/goal.dart'; // ✅ استيراد الكيان Goal

class GoalSetupScreen extends StatefulWidget {
  const GoalSetupScreen({super.key});

  @override
  State<GoalSetupScreen> createState() => _GoalSetupScreenState();
}

class _GoalSetupScreenState extends State<GoalSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _valueController = TextEditingController();
  String _selectedType = 'savings'; // ✅ نوع الهدف: توفير أو عادة أو ميزانية
  String _selectedUnit = 'week'; // ✅ وحدة الهدف: أسبوع أو شهر

  @override
  Widget build(BuildContext context) {
    // ✅ تم التحديث: استخدام AppLocalizations
    final l10n = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: TextDirection.rtl, // ✅ دعم اللغة العربية
      child: Scaffold(
        appBar: AppBar(
          title: Text('تحديد الهدف'), // ✅ يمكنك إضافة ترجمة لاحقًا
        ),
        body: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'اسم الهدف', // ✅ يمكنك إضافة ترجمة لاحقًا
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال اسم الهدف'; // ✅ يمكنك إضافة ترجمة لاحقًا
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _valueController,
                  decoration: InputDecoration(
                    labelText: 'القيمة', // ✅ يمكنك إضافة ترجمة لاحقًا
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال القيمة'; // ✅ يمكنك إضافة ترجمة لاحقًا
                    }
                    if (double.tryParse(value) == null) {
                      return 'الرجاء إدخال قيمة صحيحة'; // ✅ يمكنك إضافة ترجمة لاحقًا
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                // ✅ قائمة منسدلة لاختيار نوع الهدف
                DropdownButtonFormField<String>(
                  value: _selectedType,
                  decoration: InputDecoration(
                    labelText: 'نوع الهدف', // ✅ يمكنك إضافة ترجمة لاحقًا
                  ),
                  items: [
                    DropdownMenuItem(
                      value: 'savings',
                      child: Text('توفير'), // ✅ يمكنك إضافة ترجمة لاحقًا
                    ),
                    DropdownMenuItem(
                      value: 'habit',
                      child: Text('عادة'), // ✅ يمكنك إضافة ترجمة لاحقًا
                    ),
                    DropdownMenuItem(
                      value: 'budget', // ✅ تم التحديث: إضافة نوع "ميزانية"
                      child: Text('ميزانية'), // ✅ يمكنك إضافة ترجمة لاحقًا
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedType = value;
                      });
                    }
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء اختيار نوع الهدف'; // ✅ يمكنك إضافة ترجمة لاحقًا
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                // ✅ قائمة منسدلة لاختيار وحدة الهدف
                DropdownButtonFormField<String>(
                  value: _selectedUnit,
                  decoration: InputDecoration(
                    labelText: 'وحدة الهدف', // ✅ يمكنك إضافة ترجمة لاحقًا
                  ),
                  items: [
                    DropdownMenuItem(
                      value: 'week',
                      child: Text('أسبوع'), // ✅ يمكنك إضافة ترجمة لاحقًا
                    ),
                    DropdownMenuItem(
                      value: 'month',
                      child: Text('شهر'), // ✅ يمكنك إضافة ترجمة لاحقًا
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedUnit = value;
                      });
                    }
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء اختيار وحدة الهدف'; // ✅ يمكنك إضافة ترجمة لاحقًا
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final goal = Goal(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        title: _titleController.text,
                        targetValue: double.parse(_valueController.text),
                        type: _selectedType,
                        unit: _selectedUnit,
                        progress: 0, // ✅ تبدأ التقدم من 0
                      );
                      // ✅ هنا يمكنك حفظ الهدف في قاعدة البيانات (Firebase أو Hive)
                      // ✅ مثلاً: context.read<GoalsBloc>().add(AddGoal(goal));
                      Navigator.pop(context);
                    }
                  },
                  child: Text('حفظ'), // ✅ يمكنك إضافة ترجمة لاحقًا
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
