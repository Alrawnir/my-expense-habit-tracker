import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static const FirebaseOptions currentPlatform = FirebaseOptions(
    apiKey: 'AIzaSyDUkYFZemd00DUdwUaDqJfUjIuczm4eJeQ',
    appId: '1:208816154195:web:00656bdc0fe38c8e1c08a6', // ← من قسم Android
    messagingSenderId: '208816154195', // ← Project Number
    projectId: 'my-expense-habit-app', // ← من Project Settings
    storageBucket: 'my-expense-habit-app.firebasestorage.app', // ← من Project Settings
  );
}