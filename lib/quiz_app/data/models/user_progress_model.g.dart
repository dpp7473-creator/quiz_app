// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProgressModelImpl _$$UserProgressModelImplFromJson(
  Map<String, dynamic> json,
) => _$UserProgressModelImpl(
  level: (json['level'] as num).toInt(),
  currentXP: (json['current_xp'] as num).toInt(),
  nextLevelXP: (json['next_level_xp'] as num).toInt(),
  dayStreak: (json['day_streak'] as num).toInt(),
  totalPoints: (json['total_points'] as num).toInt(),
  rank: json['rank'] as String,
);

Map<String, dynamic> _$$UserProgressModelImplToJson(
  _$UserProgressModelImpl instance,
) => <String, dynamic>{
  'level': instance.level,
  'current_xp': instance.currentXP,
  'next_level_xp': instance.nextLevelXP,
  'day_streak': instance.dayStreak,
  'total_points': instance.totalPoints,
  'rank': instance.rank,
};
