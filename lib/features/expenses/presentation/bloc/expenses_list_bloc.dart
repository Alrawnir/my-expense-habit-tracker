import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/expense.dart';
import '../../domain/usecases/add_expense_usecase.dart';
import '../../domain/usecases/get_expenses_usecase.dart';

part 'expenses_list_event.dart';
part 'expenses_list_state.dart';

class ExpensesListBloc extends Bloc<ExpensesListEvent, ExpensesListState> {
  final GetExpensesUseCase getExpensesUseCase;
  final AddExpenseUseCase addExpenseUseCase;

  ExpensesListBloc({
    required this.getExpensesUseCase,
    required this.addExpenseUseCase,
  }) : super(ExpensesListInitial()) {
    on<ExpensesListStarted>((event, emit) async {
      emit(ExpensesListLoading());
      try {
        final expenses = await getExpensesUseCase();
        emit(ExpensesListLoaded(expenses));
      } catch (e) {
        emit(ExpensesListError(e.toString()));
      }
    });

    on<AddExpenseToList>((event, emit) async {
      if (state is ExpensesListLoaded) {
        final currentState = state as ExpensesListLoaded;
        try {
          await addExpenseUseCase(event.expense);
          final updated = [...currentState.expenses, event.expense];
          emit(ExpensesListLoaded(updated));
        } catch (e) {
          emit(ExpensesListError(e.toString()));
        }
      }
    });
  }
}
