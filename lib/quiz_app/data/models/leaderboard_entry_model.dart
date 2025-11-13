// data/models/leaderboard_entry_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/leaderboard_entry.dart';

part 'leaderboard_entry_model.freezed.dart';
part 'leaderboard_entry_model.g.dart';

@freezed
class LeaderboardEntryModel with _$LeaderboardEntryModel {
  const factory LeaderboardEntryModel({
    @JsonKey(name: 'rank') required int rank,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'points') required int points,
    @JsonKey(name: 'prize') required String? prize,
  }) = _LeaderboardEntryModel;

  factory LeaderboardEntryModel.fromJson(Map<String, dynamic> json) =>
      _$LeaderboardEntryModelFromJson(json);

  factory LeaderboardEntryModel.fromEntity(LeaderboardEntry entity) {
    return LeaderboardEntryModel(
      rank: entity.rank,
      name: entity.name,
      points: entity.points,
      prize: entity.prize,
    );
  }
}

extension LeaderboardEntryModelX on LeaderboardEntryModel {
  LeaderboardEntry toEntity() {
    return LeaderboardEntry(
      rank: rank,
      name: name,
      points: points,
      prize: prize,
    );
  }

}