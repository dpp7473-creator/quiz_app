// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recent_activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$RecentActivity {
  String get quizName => throw _privateConstructorUsedError;
  int get pointsEarned => throw _privateConstructorUsedError;
  DateTime get completedAt => throw _privateConstructorUsedError;

  /// Create a copy of RecentActivity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecentActivityCopyWith<RecentActivity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecentActivityCopyWith<$Res> {
  factory $RecentActivityCopyWith(
    RecentActivity value,
    $Res Function(RecentActivity) then,
  ) = _$RecentActivityCopyWithImpl<$Res, RecentActivity>;
  @useResult
  $Res call({String quizName, int pointsEarned, DateTime completedAt});
}

/// @nodoc
class _$RecentActivityCopyWithImpl<$Res, $Val extends RecentActivity>
    implements $RecentActivityCopyWith<$Res> {
  _$RecentActivityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecentActivity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quizName = null,
    Object? pointsEarned = null,
    Object? completedAt = null,
  }) {
    return _then(
      _value.copyWith(
            quizName: null == quizName
                ? _value.quizName
                : quizName // ignore: cast_nullable_to_non_nullable
                      as String,
            pointsEarned: null == pointsEarned
                ? _value.pointsEarned
                : pointsEarned // ignore: cast_nullable_to_non_nullable
                      as int,
            completedAt: null == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RecentActivityImplCopyWith<$Res>
    implements $RecentActivityCopyWith<$Res> {
  factory _$$RecentActivityImplCopyWith(
    _$RecentActivityImpl value,
    $Res Function(_$RecentActivityImpl) then,
  ) = __$$RecentActivityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String quizName, int pointsEarned, DateTime completedAt});
}

/// @nodoc
class __$$RecentActivityImplCopyWithImpl<$Res>
    extends _$RecentActivityCopyWithImpl<$Res, _$RecentActivityImpl>
    implements _$$RecentActivityImplCopyWith<$Res> {
  __$$RecentActivityImplCopyWithImpl(
    _$RecentActivityImpl _value,
    $Res Function(_$RecentActivityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecentActivity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quizName = null,
    Object? pointsEarned = null,
    Object? completedAt = null,
  }) {
    return _then(
      _$RecentActivityImpl(
        quizName: null == quizName
            ? _value.quizName
            : quizName // ignore: cast_nullable_to_non_nullable
                  as String,
        pointsEarned: null == pointsEarned
            ? _value.pointsEarned
            : pointsEarned // ignore: cast_nullable_to_non_nullable
                  as int,
        completedAt: null == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$RecentActivityImpl implements _RecentActivity {
  const _$RecentActivityImpl({
    required this.quizName,
    required this.pointsEarned,
    required this.completedAt,
  });

  @override
  final String quizName;
  @override
  final int pointsEarned;
  @override
  final DateTime completedAt;

  @override
  String toString() {
    return 'RecentActivity(quizName: $quizName, pointsEarned: $pointsEarned, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecentActivityImpl &&
            (identical(other.quizName, quizName) ||
                other.quizName == quizName) &&
            (identical(other.pointsEarned, pointsEarned) ||
                other.pointsEarned == pointsEarned) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, quizName, pointsEarned, completedAt);

  /// Create a copy of RecentActivity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecentActivityImplCopyWith<_$RecentActivityImpl> get copyWith =>
      __$$RecentActivityImplCopyWithImpl<_$RecentActivityImpl>(
        this,
        _$identity,
      );
}

abstract class _RecentActivity implements RecentActivity {
  const factory _RecentActivity({
    required final String quizName,
    required final int pointsEarned,
    required final DateTime completedAt,
  }) = _$RecentActivityImpl;

  @override
  String get quizName;
  @override
  int get pointsEarned;
  @override
  DateTime get completedAt;

  /// Create a copy of RecentActivity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecentActivityImplCopyWith<_$RecentActivityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
