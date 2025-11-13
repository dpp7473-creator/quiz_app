// domain/entities/quiz.dart
import 'package:freezed_annotation/freezed_annotation.dart';
part 'quiz.freezed.dart';

@freezed
class Quiz with _$Quiz {
  const factory Quiz({
    required String id,
    required String title,
    required String description,
    required int duration,
    required int level,
    required String category,
    required int questionCount,
  }) = _Quiz;
}