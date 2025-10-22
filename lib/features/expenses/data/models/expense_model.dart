import 'package:my_expense_habit_app/features/expenses/domain/entities/expense.dart';

class ExpenseModel {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String category; 
  final String description;// ✅ تم التحديث: إضافة التصنيف

  ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    required this.description, // ✅ تم التحديث
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category,
       'description': title, // ✅ تم التحديث
    };
  }

  factory ExpenseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseModel(
      id: json['id'],
      title: json['title'],
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date']),
      category: json['category'] ?? 'general',
      description: json['title'] ,
      // ✅ تم التحديث: قيمة افتراضية
    );
  }

  Expense toEntity() {
    return Expense(
      id: id,
      title: title,
      amount: amount,
      date: date,
      category: category,
      description: description,
       // ✅ تم التحديث
    );
  }
}
