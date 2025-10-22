class Goal {
  final String id;
  final String title;
  final double targetValue;
  final String type; // 'savings' أو 'habit'
  final String unit; // 'week' أو 'month'
  final double progress; // التقدم الحالي

  Goal({
    required this.id,
    required this.title,
    required this.targetValue,
    required this.type,
    required this.unit,
    required this.progress,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'targetValue': targetValue,
      'type': type,
      'unit': unit,
      'progress': progress,
    };
  }

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: json['id'],
      title: json['title'],
      targetValue: (json['targetValue'] as num).toDouble(),
      type: json['type'],
      unit: json['unit'],
      progress: (json['progress'] as num).toDouble(),
    );
  }
}
