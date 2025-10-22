import 'package:cloud_firestore/cloud_firestore.dart';

abstract class HabitRemoteDataSource {
  Future<List<Map<String, dynamic>>> getHabits();
  Future<void> addHabit(Map<String, dynamic> habit);
  // أضف وظائف أخرى (Update, Delete) حسب الحاجة
}

class HabitRemoteDataSourceImpl implements HabitRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<List<Map<String, dynamic>>> getHabits() async {
    final snapshot = await _firestore.collection('habits').get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  @override
  Future<void> addHabit(Map<String, dynamic> habit) async {
    await _firestore.collection('habits').add(habit);
  }
}
