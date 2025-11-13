// presentation/category/bloc/category_quizzes_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/use_cases/get_quizzes_by_category_use_case.dart';
import '../../../domain/entities/quiz.dart';

part 'category_quizzes_event.dart';
part 'category_quizzes_state.dart';
part 'category_quizzes_bloc.freezed.dart';

class CategoryQuizzesBloc extends Bloc<CategoryQuizzesEvent, CategoryQuizzesState> {
  final GetQuizzesByCategoryUseCase _getQuizzesByCategoryUseCase;

  CategoryQuizzesBloc(this._getQuizzesByCategoryUseCase) : super(const _Initial()) {
    on<_LoadQuizzes>(_onLoadQuizzes);
  }

  Future<void> _onLoadQuizzes(
      _LoadQuizzes event,
      Emitter<CategoryQuizzesState> emit,
      ) async {
    emit(const _Loading());
    try {
      final quizzes = await _getQuizzesByCategoryUseCase(event.category);
      emit(_Loaded(quizzes: quizzes, category: event.category));
    } catch (e) {
      emit(_Error(e.toString()));
    }
  }
}