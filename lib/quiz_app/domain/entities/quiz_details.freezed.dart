// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$QuizDetails {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  int get questionCount => throw _privateConstructorUsedError;
  int get timePerQuestion => throw _privateConstructorUsedError;
  int get pointsPerAnswer => throw _privateConstructorUsedError;
  bool get isTimed => throw _privateConstructorUsedError;

  /// Create a copy of QuizDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuizDetailsCopyWith<QuizDetails> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizDetailsCopyWith<$Res> {
  factory $QuizDetailsCopyWith(
    QuizDetails value,
    $Res Function(QuizDetails) then,
  ) = _$QuizDetailsCopyWithImpl<$Res, QuizDetails>;
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    int level,
    int questionCount,
    int timePerQuestion,
    int pointsPerAnswer,
    bool isTimed,
  });
}

/// @nodoc
class _$QuizDetailsCopyWithImpl<$Res, $Val extends QuizDetails>
    implements $QuizDetailsCopyWith<$Res> {
  _$QuizDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? level = null,
    Object? questionCount = null,
    Object? timePerQuestion = null,
    Object? pointsPerAnswer = null,
    Object? isTimed = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            level: null == level
                ? _value.level
                : level // ignore: cast_nullable_to_non_nullable
                      as int,
            questionCount: null == questionCount
                ? _value.questionCount
                : questionCount // ignore: cast_nullable_to_non_nullable
                      as int,
            timePerQuestion: null == timePerQuestion
                ? _value.timePerQuestion
                : timePerQuestion // ignore: cast_nullable_to_non_nullable
                      as int,
            pointsPerAnswer: null == pointsPerAnswer
                ? _value.pointsPerAnswer
                : pointsPerAnswer // ignore: cast_nullable_to_non_nullable
                      as int,
            isTimed: null == isTimed
                ? _value.isTimed
                : isTimed // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuizDetailsImplCopyWith<$Res>
    implements $QuizDetailsCopyWith<$Res> {
  factory _$$QuizDetailsImplCopyWith(
    _$QuizDetailsImpl value,
    $Res Function(_$QuizDetailsImpl) then,
  ) = __$$QuizDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    int level,
    int questionCount,
    int timePerQuestion,
    int pointsPerAnswer,
    bool isTimed,
  });
}

/// @nodoc
class __$$QuizDetailsImplCopyWithImpl<$Res>
    extends _$QuizDetailsCopyWithImpl<$Res, _$QuizDetailsImpl>
    implements _$$QuizDetailsImplCopyWith<$Res> {
  __$$QuizDetailsImplCopyWithImpl(
    _$QuizDetailsImpl _value,
    $Res Function(_$QuizDetailsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? level = null,
    Object? questionCount = null,
    Object? timePerQuestion = null,
    Object? pointsPerAnswer = null,
    Object? isTimed = null,
  }) {
    return _then(
      _$QuizDetailsImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        level: null == level
            ? _value.level
            : level // ignore: cast_nullable_to_non_nullable
                  as int,
        questionCount: null == questionCount
            ? _value.questionCount
            : questionCount // ignore: cast_nullable_to_non_nullable
                  as int,
        timePerQuestion: null == timePerQuestion
            ? _value.timePerQuestion
            : timePerQuestion // ignore: cast_nullable_to_non_nullable
                  as int,
        pointsPerAnswer: null == pointsPerAnswer
            ? _value.pointsPerAnswer
            : pointsPerAnswer // ignore: cast_nullable_to_non_nullable
                  as int,
        isTimed: null == isTimed
            ? _value.isTimed
            : isTimed // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$QuizDetailsImpl implements _QuizDetails {
  const _$QuizDetailsImpl({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    required this.questionCount,
    required this.timePerQuestion,
    required this.pointsPerAnswer,
    required this.isTimed,
  });

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final int level;
  @override
  final int questionCount;
  @override
  final int timePerQuestion;
  @override
  final int pointsPerAnswer;
  @override
  final bool isTimed;

  @override
  String toString() {
    return 'QuizDetails(id: $id, title: $title, description: $description, level: $level, questionCount: $questionCount, timePerQuestion: $timePerQuestion, pointsPerAnswer: $pointsPerAnswer, isTimed: $isTimed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizDetailsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.questionCount, questionCount) ||
                other.questionCount == questionCount) &&
            (identical(other.timePerQuestion, timePerQuestion) ||
                other.timePerQuestion == timePerQuestion) &&
            (identical(other.pointsPerAnswer, pointsPerAnswer) ||
                other.pointsPerAnswer == pointsPerAnswer) &&
            (identical(other.isTimed, isTimed) || other.isTimed == isTimed));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    level,
    questionCount,
    timePerQuestion,
    pointsPerAnswer,
    isTimed,
  );

  /// Create a copy of QuizDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizDetailsImplCopyWith<_$QuizDetailsImpl> get copyWith =>
      __$$QuizDetailsImplCopyWithImpl<_$QuizDetailsImpl>(this, _$identity);
}

abstract class _QuizDetails implements QuizDetails {
  const factory _QuizDetails({
    required final String id,
    required final String title,
    required final String description,
    required final int level,
    required final int questionCount,
    required final int timePerQuestion,
    required final int pointsPerAnswer,
    required final bool isTimed,
  }) = _$QuizDetailsImpl;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  int get level;
  @override
  int get questionCount;
  @override
  int get timePerQuestion;
  @override
  int get pointsPerAnswer;
  @override
  bool get isTimed;

  /// Create a copy of QuizDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuizDetailsImplCopyWith<_$QuizDetailsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
