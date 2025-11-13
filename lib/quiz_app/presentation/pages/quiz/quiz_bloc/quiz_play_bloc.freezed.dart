// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_play_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$QuizPlayEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String quizId) started,
    required TResult Function(int answerIndex) answerSelected,
    required TResult Function() nextQuestion,
    required TResult Function() timerTicked,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String quizId)? started,
    TResult? Function(int answerIndex)? answerSelected,
    TResult? Function()? nextQuestion,
    TResult? Function()? timerTicked,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String quizId)? started,
    TResult Function(int answerIndex)? answerSelected,
    TResult Function()? nextQuestion,
    TResult Function()? timerTicked,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_AnswerSelected value) answerSelected,
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_TimerTicked value) timerTicked,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_AnswerSelected value)? answerSelected,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_TimerTicked value)? timerTicked,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_AnswerSelected value)? answerSelected,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_TimerTicked value)? timerTicked,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizPlayEventCopyWith<$Res> {
  factory $QuizPlayEventCopyWith(
    QuizPlayEvent value,
    $Res Function(QuizPlayEvent) then,
  ) = _$QuizPlayEventCopyWithImpl<$Res, QuizPlayEvent>;
}

/// @nodoc
class _$QuizPlayEventCopyWithImpl<$Res, $Val extends QuizPlayEvent>
    implements $QuizPlayEventCopyWith<$Res> {
  _$QuizPlayEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizPlayEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
    _$StartedImpl value,
    $Res Function(_$StartedImpl) then,
  ) = __$$StartedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String quizId});
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$QuizPlayEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizPlayEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? quizId = null}) {
    return _then(
      _$StartedImpl(
        null == quizId
            ? _value.quizId
            : quizId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl(this.quizId);

  @override
  final String quizId;

  @override
  String toString() {
    return 'QuizPlayEvent.started(quizId: $quizId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartedImpl &&
            (identical(other.quizId, quizId) || other.quizId == quizId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, quizId);

  /// Create a copy of QuizPlayEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      __$$StartedImplCopyWithImpl<_$StartedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String quizId) started,
    required TResult Function(int answerIndex) answerSelected,
    required TResult Function() nextQuestion,
    required TResult Function() timerTicked,
  }) {
    return started(quizId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String quizId)? started,
    TResult? Function(int answerIndex)? answerSelected,
    TResult? Function()? nextQuestion,
    TResult? Function()? timerTicked,
  }) {
    return started?.call(quizId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String quizId)? started,
    TResult Function(int answerIndex)? answerSelected,
    TResult Function()? nextQuestion,
    TResult Function()? timerTicked,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(quizId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_AnswerSelected value) answerSelected,
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_TimerTicked value) timerTicked,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_AnswerSelected value)? answerSelected,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_TimerTicked value)? timerTicked,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_AnswerSelected value)? answerSelected,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_TimerTicked value)? timerTicked,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements QuizPlayEvent {
  const factory _Started(final String quizId) = _$StartedImpl;

  String get quizId;

  /// Create a copy of QuizPlayEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AnswerSelectedImplCopyWith<$Res> {
  factory _$$AnswerSelectedImplCopyWith(
    _$AnswerSelectedImpl value,
    $Res Function(_$AnswerSelectedImpl) then,
  ) = __$$AnswerSelectedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int answerIndex});
}

/// @nodoc
class __$$AnswerSelectedImplCopyWithImpl<$Res>
    extends _$QuizPlayEventCopyWithImpl<$Res, _$AnswerSelectedImpl>
    implements _$$AnswerSelectedImplCopyWith<$Res> {
  __$$AnswerSelectedImplCopyWithImpl(
    _$AnswerSelectedImpl _value,
    $Res Function(_$AnswerSelectedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizPlayEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? answerIndex = null}) {
    return _then(
      _$AnswerSelectedImpl(
        null == answerIndex
            ? _value.answerIndex
            : answerIndex // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$AnswerSelectedImpl implements _AnswerSelected {
  const _$AnswerSelectedImpl(this.answerIndex);

  @override
  final int answerIndex;

  @override
  String toString() {
    return 'QuizPlayEvent.answerSelected(answerIndex: $answerIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnswerSelectedImpl &&
            (identical(other.answerIndex, answerIndex) ||
                other.answerIndex == answerIndex));
  }

  @override
  int get hashCode => Object.hash(runtimeType, answerIndex);

  /// Create a copy of QuizPlayEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnswerSelectedImplCopyWith<_$AnswerSelectedImpl> get copyWith =>
      __$$AnswerSelectedImplCopyWithImpl<_$AnswerSelectedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String quizId) started,
    required TResult Function(int answerIndex) answerSelected,
    required TResult Function() nextQuestion,
    required TResult Function() timerTicked,
  }) {
    return answerSelected(answerIndex);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String quizId)? started,
    TResult? Function(int answerIndex)? answerSelected,
    TResult? Function()? nextQuestion,
    TResult? Function()? timerTicked,
  }) {
    return answerSelected?.call(answerIndex);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String quizId)? started,
    TResult Function(int answerIndex)? answerSelected,
    TResult Function()? nextQuestion,
    TResult Function()? timerTicked,
    required TResult orElse(),
  }) {
    if (answerSelected != null) {
      return answerSelected(answerIndex);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_AnswerSelected value) answerSelected,
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_TimerTicked value) timerTicked,
  }) {
    return answerSelected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_AnswerSelected value)? answerSelected,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_TimerTicked value)? timerTicked,
  }) {
    return answerSelected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_AnswerSelected value)? answerSelected,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_TimerTicked value)? timerTicked,
    required TResult orElse(),
  }) {
    if (answerSelected != null) {
      return answerSelected(this);
    }
    return orElse();
  }
}

abstract class _AnswerSelected implements QuizPlayEvent {
  const factory _AnswerSelected(final int answerIndex) = _$AnswerSelectedImpl;

  int get answerIndex;

  /// Create a copy of QuizPlayEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnswerSelectedImplCopyWith<_$AnswerSelectedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NextQuestionImplCopyWith<$Res> {
  factory _$$NextQuestionImplCopyWith(
    _$NextQuestionImpl value,
    $Res Function(_$NextQuestionImpl) then,
  ) = __$$NextQuestionImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NextQuestionImplCopyWithImpl<$Res>
    extends _$QuizPlayEventCopyWithImpl<$Res, _$NextQuestionImpl>
    implements _$$NextQuestionImplCopyWith<$Res> {
  __$$NextQuestionImplCopyWithImpl(
    _$NextQuestionImpl _value,
    $Res Function(_$NextQuestionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizPlayEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$NextQuestionImpl implements _NextQuestion {
  const _$NextQuestionImpl();

  @override
  String toString() {
    return 'QuizPlayEvent.nextQuestion()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$NextQuestionImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String quizId) started,
    required TResult Function(int answerIndex) answerSelected,
    required TResult Function() nextQuestion,
    required TResult Function() timerTicked,
  }) {
    return nextQuestion();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String quizId)? started,
    TResult? Function(int answerIndex)? answerSelected,
    TResult? Function()? nextQuestion,
    TResult? Function()? timerTicked,
  }) {
    return nextQuestion?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String quizId)? started,
    TResult Function(int answerIndex)? answerSelected,
    TResult Function()? nextQuestion,
    TResult Function()? timerTicked,
    required TResult orElse(),
  }) {
    if (nextQuestion != null) {
      return nextQuestion();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_AnswerSelected value) answerSelected,
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_TimerTicked value) timerTicked,
  }) {
    return nextQuestion(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_AnswerSelected value)? answerSelected,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_TimerTicked value)? timerTicked,
  }) {
    return nextQuestion?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_AnswerSelected value)? answerSelected,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_TimerTicked value)? timerTicked,
    required TResult orElse(),
  }) {
    if (nextQuestion != null) {
      return nextQuestion(this);
    }
    return orElse();
  }
}

abstract class _NextQuestion implements QuizPlayEvent {
  const factory _NextQuestion() = _$NextQuestionImpl;
}

/// @nodoc
abstract class _$$TimerTickedImplCopyWith<$Res> {
  factory _$$TimerTickedImplCopyWith(
    _$TimerTickedImpl value,
    $Res Function(_$TimerTickedImpl) then,
  ) = __$$TimerTickedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TimerTickedImplCopyWithImpl<$Res>
    extends _$QuizPlayEventCopyWithImpl<$Res, _$TimerTickedImpl>
    implements _$$TimerTickedImplCopyWith<$Res> {
  __$$TimerTickedImplCopyWithImpl(
    _$TimerTickedImpl _value,
    $Res Function(_$TimerTickedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizPlayEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TimerTickedImpl implements _TimerTicked {
  const _$TimerTickedImpl();

  @override
  String toString() {
    return 'QuizPlayEvent.timerTicked()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TimerTickedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String quizId) started,
    required TResult Function(int answerIndex) answerSelected,
    required TResult Function() nextQuestion,
    required TResult Function() timerTicked,
  }) {
    return timerTicked();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String quizId)? started,
    TResult? Function(int answerIndex)? answerSelected,
    TResult? Function()? nextQuestion,
    TResult? Function()? timerTicked,
  }) {
    return timerTicked?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String quizId)? started,
    TResult Function(int answerIndex)? answerSelected,
    TResult Function()? nextQuestion,
    TResult Function()? timerTicked,
    required TResult orElse(),
  }) {
    if (timerTicked != null) {
      return timerTicked();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_AnswerSelected value) answerSelected,
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_TimerTicked value) timerTicked,
  }) {
    return timerTicked(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_AnswerSelected value)? answerSelected,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_TimerTicked value)? timerTicked,
  }) {
    return timerTicked?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_AnswerSelected value)? answerSelected,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_TimerTicked value)? timerTicked,
    required TResult orElse(),
  }) {
    if (timerTicked != null) {
      return timerTicked(this);
    }
    return orElse();
  }
}

abstract class _TimerTicked implements QuizPlayEvent {
  const factory _TimerTicked() = _$TimerTickedImpl;
}

/// @nodoc
mixin _$QuizPlayState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )
    playing,
    required TResult Function(int score, int correctAnswers, int totalQuestions)
    completed,
    required TResult Function(String message) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult? Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult? Function(String message)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Playing value) playing,
    required TResult Function(_Completed value) completed,
    required TResult Function(_Error value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Playing value)? playing,
    TResult? Function(_Completed value)? completed,
    TResult? Function(_Error value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Playing value)? playing,
    TResult Function(_Completed value)? completed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizPlayStateCopyWith<$Res> {
  factory $QuizPlayStateCopyWith(
    QuizPlayState value,
    $Res Function(QuizPlayState) then,
  ) = _$QuizPlayStateCopyWithImpl<$Res, QuizPlayState>;
}

/// @nodoc
class _$QuizPlayStateCopyWithImpl<$Res, $Val extends QuizPlayState>
    implements $QuizPlayStateCopyWith<$Res> {
  _$QuizPlayStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
    _$InitialImpl value,
    $Res Function(_$InitialImpl) then,
  ) = __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$QuizPlayStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
    _$InitialImpl _value,
    $Res Function(_$InitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'QuizPlayState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )
    playing,
    required TResult Function(int score, int correctAnswers, int totalQuestions)
    completed,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult? Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Playing value) playing,
    required TResult Function(_Completed value) completed,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Playing value)? playing,
    TResult? Function(_Completed value)? completed,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Playing value)? playing,
    TResult Function(_Completed value)? completed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements QuizPlayState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
    _$LoadingImpl value,
    $Res Function(_$LoadingImpl) then,
  ) = __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$QuizPlayStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
    _$LoadingImpl _value,
    $Res Function(_$LoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'QuizPlayState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )
    playing,
    required TResult Function(int score, int correctAnswers, int totalQuestions)
    completed,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult? Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Playing value) playing,
    required TResult Function(_Completed value) completed,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Playing value)? playing,
    TResult? Function(_Completed value)? completed,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Playing value)? playing,
    TResult Function(_Completed value)? completed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements QuizPlayState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$PlayingImplCopyWith<$Res> {
  factory _$$PlayingImplCopyWith(
    _$PlayingImpl value,
    $Res Function(_$PlayingImpl) then,
  ) = __$$PlayingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    QuizQuestion currentQuestion,
    int totalQuestions,
    int timeRemaining,
    int? selectedAnswer,
    List<QuizQuestion> questions,
    int currentQuestionIndex,
    int correctAnswers,
    bool showResult,
  });

  $QuizQuestionCopyWith<$Res> get currentQuestion;
}

/// @nodoc
class __$$PlayingImplCopyWithImpl<$Res>
    extends _$QuizPlayStateCopyWithImpl<$Res, _$PlayingImpl>
    implements _$$PlayingImplCopyWith<$Res> {
  __$$PlayingImplCopyWithImpl(
    _$PlayingImpl _value,
    $Res Function(_$PlayingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentQuestion = null,
    Object? totalQuestions = null,
    Object? timeRemaining = null,
    Object? selectedAnswer = freezed,
    Object? questions = null,
    Object? currentQuestionIndex = null,
    Object? correctAnswers = null,
    Object? showResult = null,
  }) {
    return _then(
      _$PlayingImpl(
        currentQuestion: null == currentQuestion
            ? _value.currentQuestion
            : currentQuestion // ignore: cast_nullable_to_non_nullable
                  as QuizQuestion,
        totalQuestions: null == totalQuestions
            ? _value.totalQuestions
            : totalQuestions // ignore: cast_nullable_to_non_nullable
                  as int,
        timeRemaining: null == timeRemaining
            ? _value.timeRemaining
            : timeRemaining // ignore: cast_nullable_to_non_nullable
                  as int,
        selectedAnswer: freezed == selectedAnswer
            ? _value.selectedAnswer
            : selectedAnswer // ignore: cast_nullable_to_non_nullable
                  as int?,
        questions: null == questions
            ? _value._questions
            : questions // ignore: cast_nullable_to_non_nullable
                  as List<QuizQuestion>,
        currentQuestionIndex: null == currentQuestionIndex
            ? _value.currentQuestionIndex
            : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        correctAnswers: null == correctAnswers
            ? _value.correctAnswers
            : correctAnswers // ignore: cast_nullable_to_non_nullable
                  as int,
        showResult: null == showResult
            ? _value.showResult
            : showResult // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $QuizQuestionCopyWith<$Res> get currentQuestion {
    return $QuizQuestionCopyWith<$Res>(_value.currentQuestion, (value) {
      return _then(_value.copyWith(currentQuestion: value));
    });
  }
}

/// @nodoc

class _$PlayingImpl implements _Playing {
  const _$PlayingImpl({
    required this.currentQuestion,
    required this.totalQuestions,
    required this.timeRemaining,
    required this.selectedAnswer,
    required final List<QuizQuestion> questions,
    required this.currentQuestionIndex,
    required this.correctAnswers,
    required this.showResult,
  }) : _questions = questions;

  @override
  final QuizQuestion currentQuestion;
  @override
  final int totalQuestions;
  @override
  final int timeRemaining;
  @override
  final int? selectedAnswer;
  final List<QuizQuestion> _questions;
  @override
  List<QuizQuestion> get questions {
    if (_questions is EqualUnmodifiableListView) return _questions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questions);
  }

  @override
  final int currentQuestionIndex;
  @override
  final int correctAnswers;
  @override
  final bool showResult;

  @override
  String toString() {
    return 'QuizPlayState.playing(currentQuestion: $currentQuestion, totalQuestions: $totalQuestions, timeRemaining: $timeRemaining, selectedAnswer: $selectedAnswer, questions: $questions, currentQuestionIndex: $currentQuestionIndex, correctAnswers: $correctAnswers, showResult: $showResult)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayingImpl &&
            (identical(other.currentQuestion, currentQuestion) ||
                other.currentQuestion == currentQuestion) &&
            (identical(other.totalQuestions, totalQuestions) ||
                other.totalQuestions == totalQuestions) &&
            (identical(other.timeRemaining, timeRemaining) ||
                other.timeRemaining == timeRemaining) &&
            (identical(other.selectedAnswer, selectedAnswer) ||
                other.selectedAnswer == selectedAnswer) &&
            const DeepCollectionEquality().equals(
              other._questions,
              _questions,
            ) &&
            (identical(other.currentQuestionIndex, currentQuestionIndex) ||
                other.currentQuestionIndex == currentQuestionIndex) &&
            (identical(other.correctAnswers, correctAnswers) ||
                other.correctAnswers == correctAnswers) &&
            (identical(other.showResult, showResult) ||
                other.showResult == showResult));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    currentQuestion,
    totalQuestions,
    timeRemaining,
    selectedAnswer,
    const DeepCollectionEquality().hash(_questions),
    currentQuestionIndex,
    correctAnswers,
    showResult,
  );

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayingImplCopyWith<_$PlayingImpl> get copyWith =>
      __$$PlayingImplCopyWithImpl<_$PlayingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )
    playing,
    required TResult Function(int score, int correctAnswers, int totalQuestions)
    completed,
    required TResult Function(String message) error,
  }) {
    return playing(
      currentQuestion,
      totalQuestions,
      timeRemaining,
      selectedAnswer,
      questions,
      currentQuestionIndex,
      correctAnswers,
      showResult,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult? Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult? Function(String message)? error,
  }) {
    return playing?.call(
      currentQuestion,
      totalQuestions,
      timeRemaining,
      selectedAnswer,
      questions,
      currentQuestionIndex,
      correctAnswers,
      showResult,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (playing != null) {
      return playing(
        currentQuestion,
        totalQuestions,
        timeRemaining,
        selectedAnswer,
        questions,
        currentQuestionIndex,
        correctAnswers,
        showResult,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Playing value) playing,
    required TResult Function(_Completed value) completed,
    required TResult Function(_Error value) error,
  }) {
    return playing(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Playing value)? playing,
    TResult? Function(_Completed value)? completed,
    TResult? Function(_Error value)? error,
  }) {
    return playing?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Playing value)? playing,
    TResult Function(_Completed value)? completed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (playing != null) {
      return playing(this);
    }
    return orElse();
  }
}

abstract class _Playing implements QuizPlayState {
  const factory _Playing({
    required final QuizQuestion currentQuestion,
    required final int totalQuestions,
    required final int timeRemaining,
    required final int? selectedAnswer,
    required final List<QuizQuestion> questions,
    required final int currentQuestionIndex,
    required final int correctAnswers,
    required final bool showResult,
  }) = _$PlayingImpl;

  QuizQuestion get currentQuestion;
  int get totalQuestions;
  int get timeRemaining;
  int? get selectedAnswer;
  List<QuizQuestion> get questions;
  int get currentQuestionIndex;
  int get correctAnswers;
  bool get showResult;

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayingImplCopyWith<_$PlayingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CompletedImplCopyWith<$Res> {
  factory _$$CompletedImplCopyWith(
    _$CompletedImpl value,
    $Res Function(_$CompletedImpl) then,
  ) = __$$CompletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int score, int correctAnswers, int totalQuestions});
}

/// @nodoc
class __$$CompletedImplCopyWithImpl<$Res>
    extends _$QuizPlayStateCopyWithImpl<$Res, _$CompletedImpl>
    implements _$$CompletedImplCopyWith<$Res> {
  __$$CompletedImplCopyWithImpl(
    _$CompletedImpl _value,
    $Res Function(_$CompletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? score = null,
    Object? correctAnswers = null,
    Object? totalQuestions = null,
  }) {
    return _then(
      _$CompletedImpl(
        score: null == score
            ? _value.score
            : score // ignore: cast_nullable_to_non_nullable
                  as int,
        correctAnswers: null == correctAnswers
            ? _value.correctAnswers
            : correctAnswers // ignore: cast_nullable_to_non_nullable
                  as int,
        totalQuestions: null == totalQuestions
            ? _value.totalQuestions
            : totalQuestions // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$CompletedImpl implements _Completed {
  const _$CompletedImpl({
    required this.score,
    required this.correctAnswers,
    required this.totalQuestions,
  });

  @override
  final int score;
  @override
  final int correctAnswers;
  @override
  final int totalQuestions;

  @override
  String toString() {
    return 'QuizPlayState.completed(score: $score, correctAnswers: $correctAnswers, totalQuestions: $totalQuestions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompletedImpl &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.correctAnswers, correctAnswers) ||
                other.correctAnswers == correctAnswers) &&
            (identical(other.totalQuestions, totalQuestions) ||
                other.totalQuestions == totalQuestions));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, score, correctAnswers, totalQuestions);

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompletedImplCopyWith<_$CompletedImpl> get copyWith =>
      __$$CompletedImplCopyWithImpl<_$CompletedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )
    playing,
    required TResult Function(int score, int correctAnswers, int totalQuestions)
    completed,
    required TResult Function(String message) error,
  }) {
    return completed(score, correctAnswers, totalQuestions);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult? Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult? Function(String message)? error,
  }) {
    return completed?.call(score, correctAnswers, totalQuestions);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed(score, correctAnswers, totalQuestions);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Playing value) playing,
    required TResult Function(_Completed value) completed,
    required TResult Function(_Error value) error,
  }) {
    return completed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Playing value)? playing,
    TResult? Function(_Completed value)? completed,
    TResult? Function(_Error value)? error,
  }) {
    return completed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Playing value)? playing,
    TResult Function(_Completed value)? completed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed(this);
    }
    return orElse();
  }
}

abstract class _Completed implements QuizPlayState {
  const factory _Completed({
    required final int score,
    required final int correctAnswers,
    required final int totalQuestions,
  }) = _$CompletedImpl;

  int get score;
  int get correctAnswers;
  int get totalQuestions;

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompletedImplCopyWith<_$CompletedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
    _$ErrorImpl value,
    $Res Function(_$ErrorImpl) then,
  ) = __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$QuizPlayStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
    _$ErrorImpl _value,
    $Res Function(_$ErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$ErrorImpl(
        null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'QuizPlayState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )
    playing,
    required TResult Function(int score, int correctAnswers, int totalQuestions)
    completed,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult? Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      QuizQuestion currentQuestion,
      int totalQuestions,
      int timeRemaining,
      int? selectedAnswer,
      List<QuizQuestion> questions,
      int currentQuestionIndex,
      int correctAnswers,
      bool showResult,
    )?
    playing,
    TResult Function(int score, int correctAnswers, int totalQuestions)?
    completed,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Playing value) playing,
    required TResult Function(_Completed value) completed,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Playing value)? playing,
    TResult? Function(_Completed value)? completed,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Playing value)? playing,
    TResult Function(_Completed value)? completed,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements QuizPlayState {
  const factory _Error(final String message) = _$ErrorImpl;

  String get message;

  /// Create a copy of QuizPlayState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
