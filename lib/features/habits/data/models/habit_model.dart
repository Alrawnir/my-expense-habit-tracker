import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';

class HabitModel {
  final String id;
  final String name;
  final String description;
  final int targetFrequency;
  final bool isCompleted;
  final String createdAt; // نخزن التاريخ كـ String

  HabitModel({
    required this.id,
    required this.name,
    required this.description,
    required this.targetFrequency,
    required this.isCompleted,
    required this.createdAt,
  });

  // تحويل من Habit (كيان) إلى HabitModel (نموذج)
  factory HabitModel.fromEntity(Habit habit) {
    return HabitModel(
      id: habit.id,
      name: habit.name,
      description: habit.description,
      targetFrequency: habit.targetFrequency,
      isCompleted: habit.isCompleted,
      createdAt: habit.createdAt.toIso8601String(),
    );
  }

  // تحويل من HabitModel إلى Habit (كيان)
  Habit toEntity() {
    return Habit(
      id: id,
      name: name,
      description: description,
      targetFrequency: targetFrequency,
      isCompleted: isCompleted,
      createdAt: DateTime.parse(createdAt),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'targetFrequency': targetFrequency,
      'isCompleted': isCompleted,
      'createdAt': createdAt,
    };
  }

  factory HabitModel.fromJson(Map<String, dynamic> json) {
    return HabitModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      targetFrequency: json['targetFrequency'] as int,
      isCompleted: json['isCompleted'] as bool,
      createdAt: json['createdAt'] as String,
    );
  }
}
