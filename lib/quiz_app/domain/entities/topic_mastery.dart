// domain/entities/topic_mastery.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'topic_mastery.freezed.dart';

@freezed
class TopicMastery with _$TopicMastery {
  const factory TopicMastery({
    required String topic,
    required double percentage,
  }) = _TopicMastery;
}