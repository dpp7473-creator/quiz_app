// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

QuizDetailsModel _$QuizDetailsModelFromJson(Map<String, dynamic> json) {
  return _QuizDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$QuizDetailsModel {
  @JsonKey(name: 'id')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'title')
  String get title => throw _privateConstructorUsedError;
  @JsonKey(name: 'description')
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'level')
  int get level => throw _privateConstructorUsedError;
  @JsonKey(name: 'question_count')
  int get questionCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'time_per_question')
  int get timePerQuestion => throw _privateConstructorUsedError;
  @JsonKey(name: 'points_per_answer')
  int get pointsPerAnswer => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_timed')
  bool get isTimed => throw _privateConstructorUsedError;

  /// Serializes this QuizDetailsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuizDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuizDetailsModelCopyWith<QuizDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizDetailsModelCopyWith<$Res> {
  factory $QuizDetailsModelCopyWith(
    QuizDetailsModel value,
    $Res Function(QuizDetailsModel) then,
  ) = _$QuizDetailsModelCopyWithImpl<$Res, QuizDetailsModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') String id,
    @JsonKey(name: 'title') String title,
    @JsonKey(name: 'description') String description,
    @JsonKey(name: 'level') int level,
    @JsonKey(name: 'question_count') int questionCount,
    @JsonKey(name: 'time_per_question') int timePerQuestion,
    @JsonKey(name: 'points_per_answer') int pointsPerAnswer,
    @JsonKey(name: 'is_timed') bool isTimed,
  });
}

/// @nodoc
class _$QuizDetailsModelCopyWithImpl<$Res, $Val extends QuizDetailsModel>
    implements $QuizDetailsModelCopyWith<$Res> {
  _$QuizDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizDetailsModel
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
abstract class _$$QuizDetailsModelImplCopyWith<$Res>
    implements $QuizDetailsModelCopyWith<$Res> {
  factory _$$QuizDetailsModelImplCopyWith(
    _$QuizDetailsModelImpl value,
    $Res Function(_$QuizDetailsModelImpl) then,
  ) = __$$QuizDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') String id,
    @JsonKey(name: 'title') String title,
    @JsonKey(name: 'description') String description,
    @JsonKey(name: 'level') int level,
    @JsonKey(name: 'question_count') int questionCount,
    @JsonKey(name: 'time_per_question') int timePerQuestion,
    @JsonKey(name: 'points_per_answer') int pointsPerAnswer,
    @JsonKey(name: 'is_timed') bool isTimed,
  });
}

/// @nodoc
class __$$QuizDetailsModelImplCopyWithImpl<$Res>
    extends _$QuizDetailsModelCopyWithImpl<$Res, _$QuizDetailsModelImpl>
    implements _$$QuizDetailsModelImplCopyWith<$Res> {
  __$$QuizDetailsModelImplCopyWithImpl(
    _$QuizDetailsModelImpl _value,
    $Res Function(_$QuizDetailsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizDetailsModel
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
      _$QuizDetailsModelImpl(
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
@JsonSerializable()
class _$QuizDetailsModelImpl implements _QuizDetailsModel {
  const _$QuizDetailsModelImpl({
    @JsonKey(name: 'id') required this.id,
    @JsonKey(name: 'title') required this.title,
    @JsonKey(name: 'description') required this.description,
    @JsonKey(name: 'level') required this.level,
    @JsonKey(name: 'question_count') required this.questionCount,
    @JsonKey(name: 'time_per_question') required this.timePerQuestion,
    @JsonKey(name: 'points_per_answer') required this.pointsPerAnswer,
    @JsonKey(name: 'is_timed') required this.isTimed,
  });

  factory _$QuizDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizDetailsModelImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String id;
  @override
  @JsonKey(name: 'title')
  final String title;
  @override
  @JsonKey(name: 'description')
  final String description;
  @override
  @JsonKey(name: 'level')
  final int level;
  @override
  @JsonKey(name: 'question_count')
  final int questionCount;
  @override
  @JsonKey(name: 'time_per_question')
  final int timePerQuestion;
  @override
  @JsonKey(name: 'points_per_answer')
  final int pointsPerAnswer;
  @override
  @JsonKey(name: 'is_timed')
  final bool isTimed;

  @override
  String toString() {
    return 'QuizDetailsModel(id: $id, title: $title, description: $description, level: $level, questionCount: $questionCount, timePerQuestion: $timePerQuestion, pointsPerAnswer: $pointsPerAnswer, isTimed: $isTimed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizDetailsModelImpl &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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

  /// Create a copy of QuizDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizDetailsModelImplCopyWith<_$QuizDetailsModelImpl> get copyWith =>
      __$$QuizDetailsModelImplCopyWithImpl<_$QuizDetailsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$QuizDetailsModelImplToJson(this);
  }
}

abstract class _QuizDetailsModel implements QuizDetailsModel {
  const factory _QuizDetailsModel({
    @JsonKey(name: 'id') required final String id,
    @JsonKey(name: 'title') required final String title,
    @JsonKey(name: 'description') required final String description,
    @JsonKey(name: 'level') required final int level,
    @JsonKey(name: 'question_count') required final int questionCount,
    @JsonKey(name: 'time_per_question') required final int timePerQuestion,
    @JsonKey(name: 'points_per_answer') required final int pointsPerAnswer,
    @JsonKey(name: 'is_timed') required final bool isTimed,
  }) = _$QuizDetailsModelImpl;

  factory _QuizDetailsModel.fromJson(Map<String, dynamic> json) =
      _$QuizDetailsModelImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String get id;
  @override
  @JsonKey(name: 'title')
  String get title;
  @override
  @JsonKey(name: 'description')
  String get description;
  @override
  @JsonKey(name: 'level')
  int get level;
  @override
  @JsonKey(name: 'question_count')
  int get questionCount;
  @override
  @JsonKey(name: 'time_per_question')
  int get timePerQuestion;
  @override
  @JsonKey(name: 'points_per_answer')
  int get pointsPerAnswer;
  @override
  @JsonKey(name: 'is_timed')
  bool get isTimed;

  /// Create a copy of QuizDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuizDetailsModelImplCopyWith<_$QuizDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
