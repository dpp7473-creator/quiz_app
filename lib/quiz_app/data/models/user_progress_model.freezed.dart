// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_progress_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserProgressModel _$UserProgressModelFromJson(Map<String, dynamic> json) {
  return _UserProgressModel.fromJson(json);
}

/// @nodoc
mixin _$UserProgressModel {
  @JsonKey(name: 'level')
  int get level => throw _privateConstructorUsedError;
  @JsonKey(name: 'current_xp')
  int get currentXP => throw _privateConstructorUsedError;
  @JsonKey(name: 'next_level_xp')
  int get nextLevelXP => throw _privateConstructorUsedError;
  @JsonKey(name: 'day_streak')
  int get dayStreak => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_points')
  int get totalPoints => throw _privateConstructorUsedError;
  @JsonKey(name: 'rank')
  String get rank => throw _privateConstructorUsedError;

  /// Serializes this UserProgressModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserProgressModelCopyWith<UserProgressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProgressModelCopyWith<$Res> {
  factory $UserProgressModelCopyWith(
    UserProgressModel value,
    $Res Function(UserProgressModel) then,
  ) = _$UserProgressModelCopyWithImpl<$Res, UserProgressModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'level') int level,
    @JsonKey(name: 'current_xp') int currentXP,
    @JsonKey(name: 'next_level_xp') int nextLevelXP,
    @JsonKey(name: 'day_streak') int dayStreak,
    @JsonKey(name: 'total_points') int totalPoints,
    @JsonKey(name: 'rank') String rank,
  });
}

/// @nodoc
class _$UserProgressModelCopyWithImpl<$Res, $Val extends UserProgressModel>
    implements $UserProgressModelCopyWith<$Res> {
  _$UserProgressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? level = null,
    Object? currentXP = null,
    Object? nextLevelXP = null,
    Object? dayStreak = null,
    Object? totalPoints = null,
    Object? rank = null,
  }) {
    return _then(
      _value.copyWith(
            level: null == level
                ? _value.level
                : level // ignore: cast_nullable_to_non_nullable
                      as int,
            currentXP: null == currentXP
                ? _value.currentXP
                : currentXP // ignore: cast_nullable_to_non_nullable
                      as int,
            nextLevelXP: null == nextLevelXP
                ? _value.nextLevelXP
                : nextLevelXP // ignore: cast_nullable_to_non_nullable
                      as int,
            dayStreak: null == dayStreak
                ? _value.dayStreak
                : dayStreak // ignore: cast_nullable_to_non_nullable
                      as int,
            totalPoints: null == totalPoints
                ? _value.totalPoints
                : totalPoints // ignore: cast_nullable_to_non_nullable
                      as int,
            rank: null == rank
                ? _value.rank
                : rank // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserProgressModelImplCopyWith<$Res>
    implements $UserProgressModelCopyWith<$Res> {
  factory _$$UserProgressModelImplCopyWith(
    _$UserProgressModelImpl value,
    $Res Function(_$UserProgressModelImpl) then,
  ) = __$$UserProgressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'level') int level,
    @JsonKey(name: 'current_xp') int currentXP,
    @JsonKey(name: 'next_level_xp') int nextLevelXP,
    @JsonKey(name: 'day_streak') int dayStreak,
    @JsonKey(name: 'total_points') int totalPoints,
    @JsonKey(name: 'rank') String rank,
  });
}

/// @nodoc
class __$$UserProgressModelImplCopyWithImpl<$Res>
    extends _$UserProgressModelCopyWithImpl<$Res, _$UserProgressModelImpl>
    implements _$$UserProgressModelImplCopyWith<$Res> {
  __$$UserProgressModelImplCopyWithImpl(
    _$UserProgressModelImpl _value,
    $Res Function(_$UserProgressModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? level = null,
    Object? currentXP = null,
    Object? nextLevelXP = null,
    Object? dayStreak = null,
    Object? totalPoints = null,
    Object? rank = null,
  }) {
    return _then(
      _$UserProgressModelImpl(
        level: null == level
            ? _value.level
            : level // ignore: cast_nullable_to_non_nullable
                  as int,
        currentXP: null == currentXP
            ? _value.currentXP
            : currentXP // ignore: cast_nullable_to_non_nullable
                  as int,
        nextLevelXP: null == nextLevelXP
            ? _value.nextLevelXP
            : nextLevelXP // ignore: cast_nullable_to_non_nullable
                  as int,
        dayStreak: null == dayStreak
            ? _value.dayStreak
            : dayStreak // ignore: cast_nullable_to_non_nullable
                  as int,
        totalPoints: null == totalPoints
            ? _value.totalPoints
            : totalPoints // ignore: cast_nullable_to_non_nullable
                  as int,
        rank: null == rank
            ? _value.rank
            : rank // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserProgressModelImpl implements _UserProgressModel {
  const _$UserProgressModelImpl({
    @JsonKey(name: 'level') required this.level,
    @JsonKey(name: 'current_xp') required this.currentXP,
    @JsonKey(name: 'next_level_xp') required this.nextLevelXP,
    @JsonKey(name: 'day_streak') required this.dayStreak,
    @JsonKey(name: 'total_points') required this.totalPoints,
    @JsonKey(name: 'rank') required this.rank,
  });

  factory _$UserProgressModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserProgressModelImplFromJson(json);

  @override
  @JsonKey(name: 'level')
  final int level;
  @override
  @JsonKey(name: 'current_xp')
  final int currentXP;
  @override
  @JsonKey(name: 'next_level_xp')
  final int nextLevelXP;
  @override
  @JsonKey(name: 'day_streak')
  final int dayStreak;
  @override
  @JsonKey(name: 'total_points')
  final int totalPoints;
  @override
  @JsonKey(name: 'rank')
  final String rank;

  @override
  String toString() {
    return 'UserProgressModel(level: $level, currentXP: $currentXP, nextLevelXP: $nextLevelXP, dayStreak: $dayStreak, totalPoints: $totalPoints, rank: $rank)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProgressModelImpl &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.currentXP, currentXP) ||
                other.currentXP == currentXP) &&
            (identical(other.nextLevelXP, nextLevelXP) ||
                other.nextLevelXP == nextLevelXP) &&
            (identical(other.dayStreak, dayStreak) ||
                other.dayStreak == dayStreak) &&
            (identical(other.totalPoints, totalPoints) ||
                other.totalPoints == totalPoints) &&
            (identical(other.rank, rank) || other.rank == rank));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    level,
    currentXP,
    nextLevelXP,
    dayStreak,
    totalPoints,
    rank,
  );

  /// Create a copy of UserProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProgressModelImplCopyWith<_$UserProgressModelImpl> get copyWith =>
      __$$UserProgressModelImplCopyWithImpl<_$UserProgressModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UserProgressModelImplToJson(this);
  }
}

abstract class _UserProgressModel implements UserProgressModel {
  const factory _UserProgressModel({
    @JsonKey(name: 'level') required final int level,
    @JsonKey(name: 'current_xp') required final int currentXP,
    @JsonKey(name: 'next_level_xp') required final int nextLevelXP,
    @JsonKey(name: 'day_streak') required final int dayStreak,
    @JsonKey(name: 'total_points') required final int totalPoints,
    @JsonKey(name: 'rank') required final String rank,
  }) = _$UserProgressModelImpl;

  factory _UserProgressModel.fromJson(Map<String, dynamic> json) =
      _$UserProgressModelImpl.fromJson;

  @override
  @JsonKey(name: 'level')
  int get level;
  @override
  @JsonKey(name: 'current_xp')
  int get currentXP;
  @override
  @JsonKey(name: 'next_level_xp')
  int get nextLevelXP;
  @override
  @JsonKey(name: 'day_streak')
  int get dayStreak;
  @override
  @JsonKey(name: 'total_points')
  int get totalPoints;
  @override
  @JsonKey(name: 'rank')
  String get rank;

  /// Create a copy of UserProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProgressModelImplCopyWith<_$UserProgressModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
