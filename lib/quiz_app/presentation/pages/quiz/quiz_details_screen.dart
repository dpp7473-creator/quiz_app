// presentation/quiz/quiz_details_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/quiz_app/core/router/app_router.gr.dart';
import '../../../core/di/injection_container.dart';
import '../../../domain/entities/quiz_details.dart';
import './bloc/quiz_details_bloc.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class QuizDetailsScreen extends StatelessWidget {
  final String quizId;

  const QuizDetailsScreen({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<QuizDetailsBloc>()
        ..add(QuizDetailsEvent.loadQuizDetails(quizId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Quiz Details'),
        ),
        body: BlocBuilder<QuizDetailsBloc, QuizDetailsState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox(),
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (quizDetails) => _QuizDetailsContent(quizDetails: quizDetails as QuizDetails),
              error: (message) => Center(child: Text('Error: $message')),
            );
          },
        ),
      ),
    );
  }
}

class _QuizDetailsContent extends StatelessWidget {
  final QuizDetails quizDetails;

  const _QuizDetailsContent({required this.quizDetails});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            quizDetails.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            quizDetails.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.star, size: 16, color: Colors.orange),
              const SizedBox(width: 4),
              Text('Level ${quizDetails.level}'),
              const SizedBox(width: 16),
              Icon(Icons.question_answer, size: 16, color: Colors.blue),
              const SizedBox(width: 4),
              Text('${quizDetails.questionCount} questions'),
            ],
          ),
          const SizedBox(height: 24),
          _FeatureTile(
            icon: Icons.timer,
            title: 'Timed Challenge',
            subtitle: '${quizDetails.timePerQuestion} seconds per question. Answer quickly!',
          ),
          _FeatureTile(
            icon: Icons.emoji_events,
            title: 'Earn Points',
            subtitle: '+${quizDetails.pointsPerAnswer} points per correct answer. Bonus for speed!',
          ),
          _FeatureTile(
            icon: Icons.workspace_premium,
            title: 'Win Badges',
            subtitle: 'Complete perfectly to earn special badges!',
          ),
          const SizedBox(height: 32),
          Column(
            children: [
              const Text(
                'Free Play',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () {
                  // Watch ad logic
                },
                child: const Text('Watch Ad'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  context.router.push(QuizPlayScreen(quizId: quizDetails.id));
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Start Quiz'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.blue, size: 32),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Colors.grey[600],
        ),
      ),
    );
  }
}