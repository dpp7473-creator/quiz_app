// data/models/quiz_details_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/quiz_details.dart';

part 'quiz_details_model.freezed.dart';
part 'quiz_details_model.g.dart';

@freezed
class QuizDetailsModel with _$QuizDetailsModel {
  const factory QuizDetailsModel({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'title') required String title,
    @JsonKey(name: 'description') required String description,
    @JsonKey(name: 'level') required int level,
    @JsonKey(name: 'question_count') required int questionCount,
    @JsonKey(name: 'time_per_question') required int timePerQuestion,
    @JsonKey(name: 'points_per_answer') required int pointsPerAnswer,
    @JsonKey(name: 'is_timed') required bool isTimed,
  }) = _QuizDetailsModel;

  factory QuizDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$QuizDetailsModelFromJson(json);

  factory QuizDetailsModel.fromEntity(QuizDetails entity) {
    return QuizDetailsModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      level: entity.level,
      questionCount: entity.questionCount,
      timePerQuestion: entity.timePerQuestion,
      pointsPerAnswer: entity.pointsPerAnswer,
      isTimed: entity.isTimed,
    );
  }
}

extension QuizDetailsModelX on QuizDetailsModel {
  QuizDetails toEntity() {
    return QuizDetails(
      id: id,
      title: title,
      description: description,
      level: level,
      questionCount: questionCount,
      timePerQuestion: timePerQuestion,
      pointsPerAnswer: pointsPerAnswer,
      isTimed: isTimed,
    );
  }

}