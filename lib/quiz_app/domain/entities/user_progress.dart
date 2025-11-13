// domain/entities/user_progress.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_progress.freezed.dart';

@freezed
class UserProgress with _$UserProgress {
  const factory UserProgress({
    required int level,
    required int currentXP,
    required int nextLevelXP,
    required int dayStreak,
    required int totalPoints,
    required String rank,
  }) = _UserProgress;

  // Можно добавить удобные методы
  factory UserProgress.initial() {
    return const UserProgress(
      level: 1,
      currentXP: 0,
      nextLevelXP: 100,
      dayStreak: 0,
      totalPoints: 0,
      rank: 'Bronze',
    );
  }
}

// Extension для дополнительной функциональности
extension UserProgressX on UserProgress {
  double get progress => nextLevelXP > 0 ? currentXP / nextLevelXP : 0.0;

  bool get canLevelUp => currentXP >= nextLevelXP;

  int get xpRemaining => nextLevelXP - currentXP;
}