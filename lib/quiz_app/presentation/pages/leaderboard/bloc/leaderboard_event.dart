// presentation/leaderboard/bloc/leaderboard_event.dart
part of 'leaderboard_bloc.dart';

@freezed
class LeaderboardEvent with _$LeaderboardEvent {
  const factory LeaderboardEvent.loadLeaderboard() = _LoadLeaderboard;
}