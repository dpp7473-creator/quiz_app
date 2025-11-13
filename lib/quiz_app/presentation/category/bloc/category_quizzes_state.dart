// presentation/category/bloc/category_quizzes_state.dart
part of 'category_quizzes_bloc.dart';

@freezed
class CategoryQuizzesState with _$CategoryQuizzesState {
  const factory CategoryQuizzesState.initial() = _Initial;
  const factory CategoryQuizzesState.loading() = _Loading;
  const factory CategoryQuizzesState.loaded({
    required List<Quiz> quizzes,
    required String category,
  }) = _Loaded;
  const factory CategoryQuizzesState.error(String message) = _Error;
}