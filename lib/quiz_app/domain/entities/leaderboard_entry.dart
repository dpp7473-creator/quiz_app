// domain/entities/leaderboard_entry.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'leaderboard_entry.freezed.dart';

@freezed
class LeaderboardEntry with _$LeaderboardEntry {
  const factory LeaderboardEntry({
    required int rank,
    required String name,
    required int points,
    required String? prize,
  }) = _LeaderboardEntry;
}

extension LeaderboardEntryX on LeaderboardEntry {
  bool get hasPrize => prize != null;
  String get formattedPoints => '$points points';
  String get rankText {
    switch (rank) {
      case 1: return '🥇';
      case 2: return '🥈';
      case 3: return '🥉';
      default: return '#$rank';
    }
  }
}