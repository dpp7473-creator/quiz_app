// presentation/leaderboard/bloc/leaderboard_state.dart
part of 'leaderboard_bloc.dart';

@freezed
class LeaderboardState with _$LeaderboardState {
  const factory LeaderboardState.initial() = _Initial;
  const factory LeaderboardState.loading() = _Loading;
  const factory LeaderboardState.loaded({
    required List<LeaderboardEntry> leaderboard,
  }) = _Loaded;
  const factory LeaderboardState.error(String message) = _Error;
}