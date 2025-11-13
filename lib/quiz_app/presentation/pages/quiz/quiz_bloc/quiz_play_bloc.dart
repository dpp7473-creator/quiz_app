// presentation/quiz/bloc/quiz_play_bloc.dart
import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../domain/entities/quiz_question.dart';
import '../../../../domain/use_cases/get_quiz_questions_use_case.dart';

// ПЕРЕНЕСИТЕ PART ДИРЕКТИВЫ В НАЧАЛО ФАЙЛА
part 'quiz_play_event.dart';
part 'quiz_play_state.dart';
part 'quiz_play_bloc.freezed.dart';

class QuizPlayBloc extends Bloc<QuizPlayEvent, QuizPlayState> {
  final GetQuizQuestionsUseCase _getQuizQuestionsUseCase;
  Timer? _timer;

  QuizPlayBloc(this._getQuizQuestionsUseCase) : super(const _Initial()) {
    on<_Started>(_onStarted);
    on<_AnswerSelected>(_onAnswerSelected);
    on<_NextQuestion>(_onNextQuestion);
    on<_TimerTicked>(_onTimerTicked);
  }

  Future<void> _onStarted(
      _Started event,
      Emitter<QuizPlayState> emit,
      ) async {
    emit(const _Loading());
    try {
      final questions = await _getQuizQuestionsUseCase(event.quizId);
      if (questions.isEmpty) {
        emit(const _Error('No questions found'));
        return;
      }

      _startTimer();

      emit(_Playing(
        currentQuestion: questions[0],
        totalQuestions: questions.length,
        timeRemaining: questions[0].timeLimit,
        selectedAnswer: null,
        questions: questions,
        currentQuestionIndex: 0,
        correctAnswers: 0,
        showResult: false,
      ));
    } catch (e) {
      emit(_Error(e.toString()));
    }
  }

  void _onAnswerSelected(
      _AnswerSelected event,
      Emitter<QuizPlayState> emit,
      ) {
    state.whenOrNull(
      playing: (currentQuestion, totalQuestions, timeRemaining, _, questions, currentQuestionIndex, correctAnswers, showResult) {
        _timer?.cancel();

        final isCorrect = event.answerIndex == currentQuestion.correctIndex;
        final newCorrectAnswers = isCorrect ? correctAnswers + 1 : correctAnswers;

        emit(_Playing(
          currentQuestion: currentQuestion,
          totalQuestions: totalQuestions,
          timeRemaining: timeRemaining,
          selectedAnswer: event.answerIndex,
          questions: questions,
          currentQuestionIndex: currentQuestionIndex,
          correctAnswers: newCorrectAnswers,
          showResult: true,
        ));
      },
    );
  }

  void _onNextQuestion(
      _NextQuestion event,
      Emitter<QuizPlayState> emit,
      ) {
    state.whenOrNull(
      playing: (currentQuestion, totalQuestions, timeRemaining, selectedAnswer, questions, currentQuestionIndex, correctAnswers, showResult) {
        final newIndex = currentQuestionIndex + 1;

        if (newIndex >= totalQuestions) {
          final score = correctAnswers * 100;
          emit(_Completed(
            score: score,
            correctAnswers: correctAnswers,
            totalQuestions: totalQuestions,
          ));
        } else {
          final nextQuestion = questions[newIndex];
          _startTimer();

          emit(_Playing(
            currentQuestion: nextQuestion,
            totalQuestions: totalQuestions,
            timeRemaining: nextQuestion.timeLimit,
            selectedAnswer: null,
            questions: questions,
            currentQuestionIndex: newIndex,
            correctAnswers: correctAnswers,
            showResult: false,
          ));
        }
      },
    );
  }

  void _onTimerTicked(
      _TimerTicked event,
      Emitter<QuizPlayState> emit,
      ) {
    state.whenOrNull(
      playing: (currentQuestion, totalQuestions, timeRemaining, selectedAnswer, questions, currentQuestionIndex, correctAnswers, showResult) {
        if (timeRemaining > 0) {
          emit(_Playing(
            currentQuestion: currentQuestion,
            totalQuestions: totalQuestions,
            timeRemaining: timeRemaining - 1,
            selectedAnswer: selectedAnswer,
            questions: questions,
            currentQuestionIndex: currentQuestionIndex,
            correctAnswers: correctAnswers,
            showResult: showResult,
          ));
        } else {
          add(const QuizPlayEvent.nextQuestion());
        }
      },
    );
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      add(const QuizPlayEvent.timerTicked());
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}