// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuizDetailsModelImpl _$$QuizDetailsModelImplFromJson(
  Map<String, dynamic> json,
) => _$QuizDetailsModelImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  level: (json['level'] as num).toInt(),
  questionCount: (json['question_count'] as num).toInt(),
  timePerQuestion: (json['time_per_question'] as num).toInt(),
  pointsPerAnswer: (json['points_per_answer'] as num).toInt(),
  isTimed: json['is_timed'] as bool,
);

Map<String, dynamic> _$$QuizDetailsModelImplToJson(
  _$QuizDetailsModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'level': instance.level,
  'question_count': instance.questionCount,
  'time_per_question': instance.timePerQuestion,
  'points_per_answer': instance.pointsPerAnswer,
  'is_timed': instance.isTimed,
};
