// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$UserProgress {
  int get level => throw _privateConstructorUsedError;
  int get currentXP => throw _privateConstructorUsedError;
  int get nextLevelXP => throw _privateConstructorUsedError;
  int get dayStreak => throw _privateConstructorUsedError;
  int get totalPoints => throw _privateConstructorUsedError;
  String get rank => throw _privateConstructorUsedError;

  /// Create a copy of UserProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserProgressCopyWith<UserProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProgressCopyWith<$Res> {
  factory $UserProgressCopyWith(
    UserProgress value,
    $Res Function(UserProgress) then,
  ) = _$UserProgressCopyWithImpl<$Res, UserProgress>;
  @useResult
  $Res call({
    int level,
    int currentXP,
    int nextLevelXP,
    int dayStreak,
    int totalPoints,
    String rank,
  });
}

/// @nodoc
class _$UserProgressCopyWithImpl<$Res, $Val extends UserProgress>
    implements $UserProgressCopyWith<$Res> {
  _$UserProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserProgress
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
abstract class _$$UserProgressImplCopyWith<$Res>
    implements $UserProgressCopyWith<$Res> {
  factory _$$UserProgressImplCopyWith(
    _$UserProgressImpl value,
    $Res Function(_$UserProgressImpl) then,
  ) = __$$UserProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int level,
    int currentXP,
    int nextLevelXP,
    int dayStreak,
    int totalPoints,
    String rank,
  });
}

/// @nodoc
class __$$UserProgressImplCopyWithImpl<$Res>
    extends _$UserProgressCopyWithImpl<$Res, _$UserProgressImpl>
    implements _$$UserProgressImplCopyWith<$Res> {
  __$$UserProgressImplCopyWithImpl(
    _$UserProgressImpl _value,
    $Res Function(_$UserProgressImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserProgress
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
      _$UserProgressImpl(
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

class _$UserProgressImpl implements _UserProgress {
  const _$UserProgressImpl({
    required this.level,
    required this.currentXP,
    required this.nextLevelXP,
    required this.dayStreak,
    required this.totalPoints,
    required this.rank,
  });

  @override
  final int level;
  @override
  final int currentXP;
  @override
  final int nextLevelXP;
  @override
  final int dayStreak;
  @override
  final int totalPoints;
  @override
  final String rank;

  @override
  String toString() {
    return 'UserProgress(level: $level, currentXP: $currentXP, nextLevelXP: $nextLevelXP, dayStreak: $dayStreak, totalPoints: $totalPoints, rank: $rank)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProgressImpl &&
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

  /// Create a copy of UserProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProgressImplCopyWith<_$UserProgressImpl> get copyWith =>
      __$$UserProgressImplCopyWithImpl<_$UserProgressImpl>(this, _$identity);
}

abstract class _UserProgress implements UserProgress {
  const factory _UserProgress({
    required final int level,
    required final int currentXP,
    required final int nextLevelXP,
    required final int dayStreak,
    required final int totalPoints,
    required final String rank,
  }) = _$UserProgressImpl;

  @override
  int get level;
  @override
  int get currentXP;
  @override
  int get nextLevelXP;
  @override
  int get dayStreak;
  @override
  int get totalPoints;
  @override
  String get rank;

  /// Create a copy of UserProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProgressImplCopyWith<_$UserProgressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
