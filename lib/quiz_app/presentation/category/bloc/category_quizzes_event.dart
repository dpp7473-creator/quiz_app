// presentation/category/bloc/category_quizzes_event.dart
part of 'category_quizzes_bloc.dart';

@freezed
class CategoryQuizzesEvent with _$CategoryQuizzesEvent {
  const factory CategoryQuizzesEvent.loadQuizzes(String category) = _LoadQuizzes;
}