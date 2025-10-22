import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

// BLoCs
import 'package:my_expense_habit_app/features/expenses/presentation/bloc/expenses_bloc.dart';
import 'package:my_expense_habit_app/features/habits/presentation/bloc/habits_bloc.dart';

// Repositories
import 'package:my_expense_habit_app/features/expenses/data/repositories/expense_repository_impl.dart';
import 'package:my_expense_habit_app/features/habits/data/repositories/habit_repository_impl.dart';

// Adapters
import 'package:my_expense_habit_app/features/expenses/domain/entities/expense.dart';
import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';

import 'package:my_expense_habit_app/features/auth/presentation/screens/auth_wrapper.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة آمنة
  await _initializeApp();

  runApp(const MyApp());
}

Future<void> _initializeApp() async {
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('⚠️ Firebase error: $e');
  }

  try {
    await Hive.initFlutter();
    Hive.registerAdapter(ExpenseAdapter());
    Hive.registerAdapter(HabitAdapter());
    await Hive.openBox<Expense>('expenses');
    await Hive.openBox<Habit>('habits');
  } catch (e) {
    debugPrint('⚠️ Hive error: $e');
  }


  Future<void> _initializeApp() async {
    // ... (تهيئة Firebase وHive كما هي)

    // ✅ إضافة تهيئة Supabase
    try {
      await Supabase.initialize(
        url: 'YOUR_SUPABASE_URL',
        anonKey: 'YOUR_SUPABASE_ANON_KEY',
      );
    } catch (e) {
      debugPrint('⚠️ Supabase init error: $e');
    }
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ExpensesBloc>(
          create: (context) => ExpensesBloc(
            repository: ExpenseRepositoryImpl(),
          )..add(ExpensesStarted()),
        ),
        BlocProvider<HabitsBloc>(
          create: (context) => HabitsBloc(
            repository: HabitRepositoryImpl(),
          )..add(HabitsStarted()),
        ),
      ],
      child: MaterialApp(
        title: 'My Tracker',
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en'), Locale('ar')],
        home: const AuthWrapper(),
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF84994F)),
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF84994F),
            foregroundColor: Colors.white,
          ),
        ),
      ),
    );
  }
}
