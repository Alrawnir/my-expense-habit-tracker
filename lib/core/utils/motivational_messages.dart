class MotivationalMessages {
  static const List<String> enMessages = [
    "Great job! Keep going!",
    "You're making progress!",
    "Every step counts!",
    "Stay consistent!",
    "You're doing amazing!",
    "Keep up the good work!",
    "Small steps, big results!",
    "Believe in yourself!",
    "You've got this!",
    "Keep pushing forward!",
  ];

  static const List<String> arMessages = [
    "ممتاز! استمر!",
    "أنت تحقق تقدمًا!",
    "كل خطوة تُحسب!",
    "ابقَ ملتزمًا!",
    "انت تعمل جيدا!",
    "واصل العمل الجيد!",
    "خطوات صغيرة، نتائج كبيرة!",
    "صدق في نفسك!",
    "أنت قادر على ذلك!",
    "واصل التقدم!",
  ];

  static String getRandomMessage({required String locale}) {
    final messages = locale.startsWith('ar') ? arMessages : enMessages;
    final randomIndex = DateTime.now().millisecondsSinceEpoch % messages.length;
    return messages[randomIndex];
  }
}