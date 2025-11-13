// presentation/quiz/bloc/quiz_details_event.dart
part of 'quiz_details_bloc.dart';

@freezed
class QuizDetailsEvent with _$QuizDetailsEvent {
  const factory QuizDetailsEvent.loadQuizDetails(String quizId) = _LoadQuizDetails;
}