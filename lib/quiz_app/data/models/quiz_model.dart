// data/models/quiz_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/quiz.dart';
part 'quiz_model.freezed.dart';
part 'quiz_model.g.dart';

@freezed
class QuizModel with _$QuizModel {
  const factory QuizModel({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'title') required String title,
    @JsonKey(name: 'description') required String description,
    @JsonKey(name: 'level') required int level,
    @JsonKey(name: 'duration') required int duration,
    @JsonKey(name: 'category') required String category,
    @JsonKey(name: 'question_count') required int questionCount,
  }) = _QuizModel;

  factory QuizModel.fromJson(Map<String, dynamic> json) =>
      _$QuizModelFromJson(json);

  factory QuizModel.fromEntity(Quiz entity) {
    return QuizModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      duration: entity.duration,
      questionCount: entity.questionCount,
      level: entity.level,
      category: entity.category,
    );
  }
}

extension QuizModelX on QuizModel {
  Quiz toEntity() {
    return Quiz(
      id: id,
      title: title,
      description: description,
      duration: duration,
      level: level,
      category: category,
      questionCount: questionCount,
    );
  }

}