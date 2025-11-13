// domain/entities/activity.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity.freezed.dart';

@freezed
class Activity with _$Activity {
  const factory Activity({
    required String id,
    required String quizName,
    required int pointsEarned,
    required DateTime completedAt,
  }) = _Activity;
}