// domain/entities/user_profile.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String name,
    required int level,
    required int rank,
    required int totalPoints,
    required int badgesCount,
    required int completedQuizzes,
    required int currentXP,
    required int nextLevelXP,
    // Добавим список бейджей и активностей, если нужно
  }) = _UserProfile;
}