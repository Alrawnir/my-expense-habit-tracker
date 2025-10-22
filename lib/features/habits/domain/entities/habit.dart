import 'package:equatable/equatable.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'habit.g.dart';

@HiveType(typeId: 1)
class Habit extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final int targetFrequency;

  @HiveField(4)
  final bool isCompleted;

  @HiveField(5)
  final DateTime createdAt;

  const Habit({
    required this.id,
    required this.name,
    required this.description,
    required this.targetFrequency,
    required this.isCompleted,
    required this.createdAt,
  });

  // ✅ دالة copyWith المطلوبة لتحديث الحالة
  Habit copyWith({
    String? id,
    String? name,
    String? description,
    int? targetFrequency,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      targetFrequency: targetFrequency ?? this.targetFrequency,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        targetFrequency,
        isCompleted,
        createdAt,
      ];
}
