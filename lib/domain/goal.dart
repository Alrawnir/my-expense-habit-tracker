// lib/domain/entities/goal.dart
import 'package:equatable/equatable.dart';

enum GoalType { expense, habit }

class Goal extends Equatable {
  final String id;
  final String title;
  final GoalType type;
  final double targetValue; // مثلاً: 50.0 دولار أو 10 مرات
  final int currentProgress; // مثلاً: 30 دولار أو 7 مرات
  final DateTime endDate;
  final String? relatedItemId; // مثلاً: id العادة أو فئة المصروف

  const Goal({
    required this.id,
    required this.title,
    required this.type,
    required this.targetValue,
    required this.currentProgress,
    required this.endDate,
    this.relatedItemId,
  });

  double get progressPercentage =>
      (currentProgress / targetValue.clamp(1, double.infinity)) * 100;

  bool get isCompleted => currentProgress >= targetValue;

  Goal copyWith({
    String? id,
    String? title,
    GoalType? type,
    double? targetValue,
    int? currentProgress,
    DateTime? endDate,
    String? relatedItemId,
  }) {
    return Goal(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      targetValue: targetValue ?? this.targetValue,
      currentProgress: currentProgress ?? this.currentProgress,
      endDate: endDate ?? this.endDate,
      relatedItemId: relatedItemId ?? this.relatedItemId,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        type,
        targetValue,
        currentProgress,
        endDate,
        relatedItemId,
      ];
}