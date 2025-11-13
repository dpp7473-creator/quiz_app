// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuizModelImpl _$$QuizModelImplFromJson(Map<String, dynamic> json) =>
    _$QuizModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      level: (json['level'] as num).toInt(),
      duration: (json['duration'] as num).toInt(),
      category: json['category'] as String,
      questionCount: (json['question_count'] as num).toInt(),
    );

Map<String, dynamic> _$$QuizModelImplToJson(_$QuizModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'level': instance.level,
      'duration': instance.duration,
      'category': instance.category,
      'question_count': instance.questionCount,
    };
