import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_expense_habit_app/features/expenses/data/repositories/expense_repository_impl.dart';
import 'package:my_expense_habit_app/features/expenses/domain/entities/expense.dart';

part 'expenses_event.dart';
part 'expenses_state.dart';

class ExpensesBloc extends Bloc<ExpensesEvent, ExpensesState> {
  final ExpenseRepositoryImpl repository;

  ExpensesBloc({required this.repository}) : super(ExpensesInitial()) {
    on<ExpensesStarted>((event, emit) async {
      emit(ExpensesLoading());
      try {
        final expenses = await repository.getExpenses();
        emit(ExpensesLoaded(expenses));
      } catch (e) {
        emit(ExpensesError(e.toString()));
      }
    });

    on<AddExpense>((event, emit) async {
      // ❌ لا نُصدر Loading هنا — نذهب مباشرة للحالة الجديدة
      try {
        await repository.addExpense(event.expense);
        final updated = await repository.getExpenses();
        emit(ExpensesLoaded(updated));
      } catch (e) {
        emit(ExpensesError(e.toString()));
      }
    });
  }
}
