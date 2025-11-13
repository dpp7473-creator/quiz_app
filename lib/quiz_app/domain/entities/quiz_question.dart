// domain/entities/quiz_question.dart
import 'package:freezed_annotation/freezed_annotation.dart';


// domain/entities/quiz_question.dart
part 'quiz_question.freezed.dart';

@freezed
class QuizQuestion with _$QuizQuestion {
  const factory QuizQuestion({
    required String id,
    required String quizId,
    required String question,
    required List<String> options,
    required int correctIndex,
    required int timeLimit,
  }) = _QuizQuestion;
}