// presentation/quiz/bloc/quiz_play_event.dart
part of 'quiz_play_bloc.dart';

@freezed
class QuizPlayEvent with _$QuizPlayEvent {
  const factory QuizPlayEvent.started(String quizId) = _Started;
  const factory QuizPlayEvent.answerSelected(int answerIndex) = _AnswerSelected;
  const factory QuizPlayEvent.nextQuestion() = _NextQuestion;
  const factory QuizPlayEvent.timerTicked() = _TimerTicked;
}