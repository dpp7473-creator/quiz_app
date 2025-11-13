// domain/entities/quiz_details.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_details.freezed.dart';

@freezed
class QuizDetails with _$QuizDetails {
  const factory QuizDetails({
    required String id,
    required String title,
    required String description,
    required int level,
    required int questionCount,
    required int timePerQuestion,
    required int pointsPerAnswer,
    required bool isTimed,
  }) = _QuizDetails;
}

extension QuizDetailsX on QuizDetails {
  int get totalTime => questionCount * timePerQuestion;
  int get maxPoints => questionCount * pointsPerAnswer;
  String get difficulty {
    if (level <= 3) return 'Beginner';
    if (level <= 6) return 'Intermediate';
    return 'Advanced';
  }
}