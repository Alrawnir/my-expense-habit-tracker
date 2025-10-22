import 'package:cloud_firestore/cloud_firestore.dart';

abstract class ExpenseRemoteDataSource {
  Future<List<Map<String, dynamic>>> getExpenses();
  Future<void> addExpense(Map<String, dynamic> expense);
  // أضف وظائف أخرى (Update, Delete) حسب الحاجة
}

class ExpenseRemoteDataSourceImpl implements ExpenseRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<List<Map<String, dynamic>>> getExpenses() async {
    final snapshot = await _firestore.collection('expenses').get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  @override
  Future<void> addExpense(Map<String, dynamic> expense) async {
    await _firestore.collection('expenses').add(expense);
  }
}
