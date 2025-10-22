// lib/presentation/screens/dashboard/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart';
import 'package:my_expense_habit_app/features/expenses/presentation/bloc/expenses_bloc.dart';
import 'package:my_expense_habit_app/features/habits/presentation/bloc/habits_bloc.dart';

// ← الاستيرادات المصححة حسب مساراتك الفعلية
import 'package:my_expense_habit_app/features/habits/presentation/screens/habits_list_screen.dart';
import 'package:my_expense_habit_app/features/expenses/presentation/screens/expenses_list_screen.dart';
import 'package:my_expense_habit_app/features/stats/presentation/screens/stats_screen.dart';
import 'package:my_expense_habit_app/features/settings/presentation/screens/settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const _HomeSummaryScreen(), // التبويب الأول: الملخص (كما كتبته)
      const HabitsListScreen(), // ← اسم الكلاس من ملفك
      const ExpensesListScreen(), // ← اسم الكلاس من ملفك
      const StatsScreen(), // ← اسم الكلاس من ملفك
      const SettingsScreen(), // ← اسم الكلاس من ملفك
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final List<String> _titles = [
      l10n.dashboard,
      l10n.habits,
      l10n.expenses,
      l10n.statistics,
      l10n.settings,
    ];

    final List<IconData> _icons = [
      Icons.home,
      Icons.check_circle_outline,
      Icons.attach_money_outlined,
      Icons.bar_chart_outlined,
      Icons.settings,
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: _screens[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF84994F),
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          items: List.generate(5, (index) {
            return BottomNavigationBarItem(
              icon: Icon(_icons[index]),
              label: _titles[index],
            );
          }),
        ),
      ),
    );
  }
}

// ← نسخة محسّنة من كودك القديم للملخص
class _HomeSummaryScreen extends StatelessWidget {
  const _HomeSummaryScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.dashboard),
          backgroundColor: const Color(0xFF84994F),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: RefreshIndicator(
            onRefresh: () async {
              context.read<ExpensesBloc>().add(const ExpensesStarted());
              context.read<HabitsBloc>().add(const HabitsStarted());
            },
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // بطاقة الترحيب
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF84994F).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(0xFF84994F),
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l10n.welcomeBack,
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            Text(
                              '${l10n.todayIs} ${now.day}/${now.month}/${now.year}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // المصروفات اليوم
                  _buildStatCard(
                    context: context,
                    icon: Icons.attach_money_outlined,
                    title: l10n.todayExpenses,
                    color: Colors.redAccent,
                    builder: (state) {
                      double todayExp = 0;
                      if (state is ExpensesLoaded) {
                        todayExp = state.expenses
                            .where((e) =>
                                e.date.day == now.day &&
                                e.date.month == now.month &&
                                e.date.year == now.year)
                            .fold<double>(0, (sum, e) => sum + e.amount);
                      }
                      return Text(
                        '${todayExp.toStringAsFixed(2)} ${l10n.currency}',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  // العادات
                  _buildStatCard(
                    context: context,
                    icon: Icons.check_circle_outline,
                    title: l10n.habitCompletion,
                    color: const Color(0xFF84994F),
                    builder: (state) {
                      int completed = 0, total = 0;
                      if (state is HabitsLoaded) {
                        completed =
                            state.habits.where((h) => h.isCompleted).length;
                        total = state.habits.length;
                      }
                      final pct = total > 0 ? (completed / total) * 100 : 0;
                      return Column(
                        children: [
                          Text('${pct.toInt()}%',
                              style: const TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(
                            value: pct / 100,
                            color: const Color(0xFF84994F),
                            backgroundColor: Colors.grey.shade200,
                            minHeight: 6,
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  // زر الانتقال السريع
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const StatsScreen()),
                        );
                      },
                      icon: const Icon(Icons.trending_up),
                      label: Text(l10n.viewFullReport),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF84994F),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Color color,
    required Widget Function(dynamic state) builder,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 12),
                Text(title, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            BlocBuilder<ExpensesBloc, ExpensesState>(
              builder: (context, state) => BlocBuilder<HabitsBloc, HabitsState>(
                builder: (context, habitState) {
                  // نحدد أي حالة نستخدم حسب نوع البيانات
                  if (title.contains('مصروف') || title.contains('Expense')) {
                    return builder(state);
                  } else {
                    return builder(habitState);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
