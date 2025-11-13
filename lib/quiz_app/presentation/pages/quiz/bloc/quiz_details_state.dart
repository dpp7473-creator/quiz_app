// presentation/quiz/bloc/quiz_details_state.dart
part of 'quiz_details_bloc.dart';

@freezed
class QuizDetailsState with _$QuizDetailsState {
  const factory QuizDetailsState.initial() = _Initial;
  const factory QuizDetailsState.loading() = _Loading;
  const factory QuizDetailsState.loaded({
    required QuizDetails quizDetails,
  }) = _Loaded;
  const factory QuizDetailsState.error(String message) = _Error;
}