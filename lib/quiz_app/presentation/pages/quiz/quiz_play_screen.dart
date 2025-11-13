// presentation/quiz/quiz_play_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:quiz_app/quiz_app/presentation/pages/quiz/quiz_bloc/quiz_play_bloc.dart';
import '../../../core/di/injection_container.dart';
import '../../../domain/entities/quiz_question.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class QuizPlayScreen extends StatelessWidget {
  final String quizId;

  const QuizPlayScreen({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<QuizPlayBloc>()..add(QuizPlayEvent.started(quizId)),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: const Text('Quiz'),
        ),
        body: BlocBuilder<QuizPlayBloc, QuizPlayState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              playing: (currentQuestion, totalQuestions, timeRemaining, selectedAnswer, questions, currentQuestionIndex, correctAnswers, showResult) =>
                  _QuestionContent(
                    question: currentQuestion,
                    totalQuestions: totalQuestions,
                    timeRemaining: timeRemaining,
                    selectedAnswer: selectedAnswer,
                    currentQuestionIndex: currentQuestionIndex,
                    showResult: showResult,
                  ),
              completed: (score, correctAnswers, totalQuestions) =>
                  _QuizCompletedContent(
                    score: score,
                    correctAnswers: correctAnswers,
                    totalQuestions: totalQuestions,
                  ),
              error: (message) => Center(child: Text('Error: $message')),
            );
          },
        ),
      ),
    );
  }
}

class _QuestionContent extends StatefulWidget {
  final QuizQuestion question;
  final int totalQuestions;
  final int timeRemaining;
  final int? selectedAnswer;
  final int currentQuestionIndex;
  final bool showResult;

  const _QuestionContent({
    required this.question,
    required this.totalQuestions,
    required this.timeRemaining,
    required this.selectedAnswer,
    required this.currentQuestionIndex,
    required this.showResult,
  });

  @override
  State<_QuestionContent> createState() => _QuestionContentState();
}

class _QuestionContentState extends State<_QuestionContent> {
  bool _showAnimation = false;
  bool _isCorrect = false;

  @override
  void didUpdateWidget(_QuestionContent oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.showResult && !oldWidget.showResult) {
      _isCorrect = widget.selectedAnswer == widget.question.correctIndex;
      setState(() {
        _showAnimation = true;
      });

      Future.delayed(const Duration(milliseconds: 2000), () {
        if (mounted) {
          setState(() {
            _showAnimation = false;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAnswerSelected = widget.selectedAnswer != null;
    final showResults = widget.showResult;

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress and Timer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${widget.currentQuestionIndex + 1} / ${widget.totalQuestions}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.red),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.timer, size: 16, color: Colors.red),
                        const SizedBox(width: 4),
                        Text(
                          '${widget.timeRemaining}',
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Question
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue),
                ),
                child: Text(
                  widget.question.question,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),

              // Options
              Expanded(
                child: ListView.builder(
                  itemCount: widget.question.options.length,
                  itemBuilder: (context, index) {
                    final isSelected = widget.selectedAnswer == index;
                    final isCorrect = index == widget.question.correctIndex;

                    return _OptionItem(
                      option: widget.question.options[index],
                      index: index,
                      isSelected: isSelected,
                      isCorrect: isCorrect,
                      showResult: showResults,
                      onTap: () {
                        if (!showResults) {
                          context.read<QuizPlayBloc>().add(
                            QuizPlayEvent.answerSelected(index),
                          );

                          Future.delayed(const Duration(milliseconds: 2500), () {
                            if (mounted && showResults) {
                              context.read<QuizPlayBloc>().add(
                                const QuizPlayEvent.nextQuestion(),
                              );
                            }
                          });
                        }
                      },
                    );
                  },
                ),
              ),

              // Next Button
              if (showResults && isAnswerSelected)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<QuizPlayBloc>().add(const QuizPlayEvent.nextQuestion());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Next Question',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),

        // Lottie анимации
        if (_showAnimation)
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10,
                        color: Colors.black.withOpacity(0.2),
                      ),
                    ],
                  ),
                  child: _isCorrect
                      ? _buildLottieAnimation('assets/animations/success.json')
                      : _buildLottieAnimation('assets/animations/error.json'),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLottieAnimation(String assetPath) {
    return LottieBuilder.asset(
      assetPath,
      fit: BoxFit.contain,
    );
  }
}

class _OptionItem extends StatelessWidget {
  final String option;
  final int index;
  final bool isSelected;
  final bool isCorrect;
  final bool showResult;
  final VoidCallback onTap;

  const _OptionItem({
    required this.option,
    required this.index,
    required this.isSelected,
    required this.isCorrect,
    required this.showResult,
    required this.onTap,
  });

  Color _getBorderColor() {
    if (!showResult) {
      return isSelected ? Colors.blue : Colors.grey[300]!;
    }

    if (isCorrect) {
      return Colors.green;
    }

    if (isSelected && !isCorrect) {
      return Colors.red;
    }

    return Colors.grey[300]!;
  }

  Color _getBackgroundColor() {
    if (!showResult) {
      return isSelected ? Colors.blue.withOpacity(0.1) : Colors.transparent;
    }

    if (isCorrect) {
      return Colors.green.withOpacity(0.1);
    }

    if (isSelected && !isCorrect) {
      return Colors.red.withOpacity(0.1);
    }

    return Colors.transparent;
  }

  Color _getTextColor() {
    if (!showResult) {
      return isSelected ? Colors.blue : Colors.black;
    }

    if (isCorrect) {
      return Colors.green;
    }

    if (isSelected && !isCorrect) {
      return Colors.red;
    }

    return Colors.black;
  }

  Widget? _getTrailingIcon() {
    if (!showResult) return null;

    if (isCorrect) {
      return const Icon(Icons.check_circle, color: Colors.green, size: 24);
    }

    if (isSelected && !isCorrect) {
      return const Icon(Icons.cancel, color: Colors.red, size: 24);
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Material(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(12),
        elevation: 2,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(
                color: _getBorderColor(),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                // Буква варианта (A, B, C, D)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: _getBorderColor(),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      String.fromCharCode(65 + index), // A, B, C, D
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Текст варианта
                Expanded(
                  child: Text(
                    option,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: _getTextColor(),
                    ),
                  ),
                ),

                // Иконка правильности
                if (_getTrailingIcon() != null) ...[
                  const SizedBox(width: 8),
                  _getTrailingIcon()!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuizCompletedContent extends StatelessWidget {
  final int score;
  final int correctAnswers;
  final int totalQuestions;

  const _QuizCompletedContent({
    required this.score,
    required this.correctAnswers,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LottieBuilder.asset(
            'assets/animations/celebration.json',
            width: 150,
            height: 150,
          ),
          const SizedBox(height: 24),
          const Text(
            'Quiz Completed!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'You got $correctAnswers out of $totalQuestions correct',
            style: const TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            '+$score points',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Back to Home'),
            ),
          ),
        ],
      ),
    );
  }
}