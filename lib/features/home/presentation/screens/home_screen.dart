import 'package:flutter/material.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart';
import 'package:my_expense_habit_app/features/home/presentation/screens/dashboard_screen.dart';
import 'package:my_expense_habit_app/features/expenses/presentation/screens/expenses_list_screen.dart';
import 'package:my_expense_habit_app/features/habits/presentation/screens/habits_list_screen.dart';
import 'package:my_expense_habit_app/features/stats/presentation/screens/stats_screen.dart';
import 'package:my_expense_habit_app/features/settings/presentation/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const ExpensesListScreen(),
    const HabitsListScreen(),
    const StatsScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        centerTitle: true,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          print('تم النقر على التبويب: $index'); // ✅ للتحقق
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(
              icon: Icon(Icons.attach_money), label: 'المصروفات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.check_circle), label: 'العادات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart), label: 'الإحصائيات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'الإعدادات'),
        ],
      ),
    );
  }
}
