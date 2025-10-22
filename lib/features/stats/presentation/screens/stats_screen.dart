import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:my_expense_habit_app/features/expenses/presentation/bloc/expenses_bloc.dart';
import 'package:my_expense_habit_app/features/habits/presentation/bloc/habits_bloc.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.statistics)),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.expensesTrend,
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                BlocBuilder<ExpensesBloc, ExpensesState>(
                  builder: (context, state) {
                    if (state is! ExpensesLoaded) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return _buildExpenseChart(state.expenses);
                  },
                ),
                const SizedBox(height: 32),
                Text(l10n.habitsProgress,
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                BlocBuilder<HabitsBloc, HabitsState>(
                  builder: (context, state) {
                    if (state is! HabitsLoaded) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final completed =
                        state.habits.where((h) => h.isCompleted).length;
                    final total = state.habits.length;
                    return _buildHabitPieChart(completed, total);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExpenseChart(List<dynamic> expenses) {
    // مثال: مصروفات الأيام السبعة الماضية
    final data = List.generate(7, (index) {
      final day = DateTime.now().subtract(Duration(days: 6 - index));
      final amount = expenses
          .where((e) =>
              e.date.day == day.day &&
              e.date.month == day.month &&
              e.date.year == day.year)
          .fold<double>(0, (sum, e) => sum + e.amount);
      return FlSpot(index.toDouble(), amount);
    });

    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: data,
              isCurved: true,
              color: const Color(0xFF84994F),
              barWidth: 3,
             dotData: const FlDotData(show: true),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitPieChart(int completed, int total) {
    final incomplete = total - completed;
    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sections: [
            if (completed > 0)
              PieChartSectionData(
                value: completed.toDouble(),
                color: const Color(0xFF84994F),
                radius: 50,
              ),
            if (incomplete > 0)
              PieChartSectionData(
                value: incomplete.toDouble(),
                color: Colors.grey.shade300,
                radius: 50,
              ),
          ],
          centerSpaceRadius: 40,
          sectionsSpace: 2,
        ),
      ),
    );
  }
}
