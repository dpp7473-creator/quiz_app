// presentation/quiz/bloc/quiz_play_state.dart
part of 'quiz_play_bloc.dart';

@freezed
class QuizPlayState with _$QuizPlayState {
  const factory QuizPlayState.initial() = _Initial;
  const factory QuizPlayState.loading() = _Loading;
  const factory QuizPlayState.playing({
    required QuizQuestion currentQuestion,
    required int totalQuestions,
    required int timeRemaining,
    required int? selectedAnswer,
    required List<QuizQuestion> questions,
    required int currentQuestionIndex,
    required int correctAnswers,
    required bool showResult,
  }) = _Playing;
  const factory QuizPlayState.completed({
    required int score,
    required int correctAnswers,
    required int totalQuestions,
  }) = _Completed;
  const factory QuizPlayState.error(String message) = _Error;
}