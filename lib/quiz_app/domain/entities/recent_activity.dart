// domain/entities/recent_activity.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'recent_activity.freezed.dart';

@freezed
class RecentActivity with _$RecentActivity {
  const factory RecentActivity({
    required String quizName,
    required int pointsEarned,
    required DateTime completedAt,
  }) = _RecentActivity;
}