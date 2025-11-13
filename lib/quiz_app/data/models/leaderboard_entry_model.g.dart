// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaderboard_entry_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LeaderboardEntryModelImpl _$$LeaderboardEntryModelImplFromJson(
  Map<String, dynamic> json,
) => _$LeaderboardEntryModelImpl(
  rank: (json['rank'] as num).toInt(),
  name: json['name'] as String,
  points: (json['points'] as num).toInt(),
  prize: json['prize'] as String?,
);

Map<String, dynamic> _$$LeaderboardEntryModelImplToJson(
  _$LeaderboardEntryModelImpl instance,
) => <String, dynamic>{
  'rank': instance.rank,
  'name': instance.name,
  'points': instance.points,
  'prize': instance.prize,
};
