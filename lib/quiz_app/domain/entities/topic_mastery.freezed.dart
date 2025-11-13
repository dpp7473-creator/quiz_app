// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'topic_mastery.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TopicMastery {
  String get topic => throw _privateConstructorUsedError;
  double get percentage => throw _privateConstructorUsedError;

  /// Create a copy of TopicMastery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TopicMasteryCopyWith<TopicMastery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TopicMasteryCopyWith<$Res> {
  factory $TopicMasteryCopyWith(
    TopicMastery value,
    $Res Function(TopicMastery) then,
  ) = _$TopicMasteryCopyWithImpl<$Res, TopicMastery>;
  @useResult
  $Res call({String topic, double percentage});
}

/// @nodoc
class _$TopicMasteryCopyWithImpl<$Res, $Val extends TopicMastery>
    implements $TopicMasteryCopyWith<$Res> {
  _$TopicMasteryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TopicMastery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? topic = null, Object? percentage = null}) {
    return _then(
      _value.copyWith(
            topic: null == topic
                ? _value.topic
                : topic // ignore: cast_nullable_to_non_nullable
                      as String,
            percentage: null == percentage
                ? _value.percentage
                : percentage // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TopicMasteryImplCopyWith<$Res>
    implements $TopicMasteryCopyWith<$Res> {
  factory _$$TopicMasteryImplCopyWith(
    _$TopicMasteryImpl value,
    $Res Function(_$TopicMasteryImpl) then,
  ) = __$$TopicMasteryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String topic, double percentage});
}

/// @nodoc
class __$$TopicMasteryImplCopyWithImpl<$Res>
    extends _$TopicMasteryCopyWithImpl<$Res, _$TopicMasteryImpl>
    implements _$$TopicMasteryImplCopyWith<$Res> {
  __$$TopicMasteryImplCopyWithImpl(
    _$TopicMasteryImpl _value,
    $Res Function(_$TopicMasteryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TopicMastery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? topic = null, Object? percentage = null}) {
    return _then(
      _$TopicMasteryImpl(
        topic: null == topic
            ? _value.topic
            : topic // ignore: cast_nullable_to_non_nullable
                  as String,
        percentage: null == percentage
            ? _value.percentage
            : percentage // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$TopicMasteryImpl implements _TopicMastery {
  const _$TopicMasteryImpl({required this.topic, required this.percentage});

  @override
  final String topic;
  @override
  final double percentage;

  @override
  String toString() {
    return 'TopicMastery(topic: $topic, percentage: $percentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TopicMasteryImpl &&
            (identical(other.topic, topic) || other.topic == topic) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, topic, percentage);

  /// Create a copy of TopicMastery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TopicMasteryImplCopyWith<_$TopicMasteryImpl> get copyWith =>
      __$$TopicMasteryImplCopyWithImpl<_$TopicMasteryImpl>(this, _$identity);
}

abstract class _TopicMastery implements TopicMastery {
  const factory _TopicMastery({
    required final String topic,
    required final double percentage,
  }) = _$TopicMasteryImpl;

  @override
  String get topic;
  @override
  double get percentage;

  /// Create a copy of TopicMastery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TopicMasteryImplCopyWith<_$TopicMasteryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
