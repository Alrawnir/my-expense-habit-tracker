import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_expense_habit_app/features/habits/domain/entities/habit.dart';
import 'package:my_expense_habit_app/features/habits/presentation/bloc/habits_bloc.dart';
import 'package:my_expense_habit_app/l10n/app_localizations.dart';
import 'add_habit_screen.dart';

class HabitsListScreen extends StatelessWidget {
  const HabitsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    context.read<HabitsBloc>().add(const HabitsStarted());

    return Scaffold(
      appBar: AppBar(title: Text(l10n.habits)),
      body: BlocBuilder<HabitsBloc, HabitsState>(
        builder: (context, state) {
          if (state is HabitsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is HabitsError) {
            return Center(child: Text('خطأ: ${state.message}'));
          }

          if (state is HabitsLoaded) {
            final habits = state.habits;
            if (habits.isEmpty) {
              return Center(child: Text(l10n.noHabits));
            }

            return ListView.builder(
              itemCount: habits.length,
              itemBuilder: (context, index) {
                final habit = habits[index];
                return ListTile(
                  title: Text(habit.name),
                  subtitle: Text(habit.description ?? ''),
                  trailing: Checkbox(
                    value: habit.isCompleted,
                    onChanged: (bool? value) {
                      // عند تغيير القيمة، نُحدث العادة
                      final updatedHabit =
                          habit.copyWith(isCompleted: value ?? false);
                      context.read<HabitsBloc>().add(UpdateHabit(updatedHabit));
                    },
                  ),
                  tileColor:
                      habit.isCompleted ? Colors.green.withOpacity(0.1) : null,
                );
              },
            );
          }

          return const Center(child: Text('...'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final Habit? habit = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddHabitScreen()),
          );
          if (habit != null) {
            context.read<HabitsBloc>().add(AddHabit(habit));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
