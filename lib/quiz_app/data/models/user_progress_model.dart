// data/models/user_progress_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/user_progress.dart';

part 'user_progress_model.freezed.dart';
part 'user_progress_model.g.dart';

@freezed
class UserProgressModel with _$UserProgressModel {
  const factory UserProgressModel({
    @JsonKey(name: 'level') required int level,
    @JsonKey(name: 'current_xp') required int currentXP,
    @JsonKey(name: 'next_level_xp') required int nextLevelXP,
    @JsonKey(name: 'day_streak') required int dayStreak,
    @JsonKey(name: 'total_points') required int totalPoints,
    @JsonKey(name: 'rank') required String rank,
  }) = _UserProgressModel;

  factory UserProgressModel.fromJson(Map<String, dynamic> json) =>
      _$UserProgressModelFromJson(json);

  factory UserProgressModel.fromEntity(UserProgress entity) {
    return UserProgressModel(
      level: entity.level,
      currentXP: entity.currentXP,
      nextLevelXP: entity.nextLevelXP,
      dayStreak: entity.dayStreak,
      totalPoints: entity.totalPoints,
      rank: entity.rank,
    );
  }
}

extension UserProgressModelX on UserProgressModel {
  UserProgress toEntity() {
    return UserProgress(
      level: level,
      currentXP: currentXP,
      nextLevelXP: nextLevelXP,
      dayStreak: dayStreak,
      totalPoints: totalPoints,
      rank: rank,
    );
  }

}