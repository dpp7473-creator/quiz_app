// presentation/category/category_quizzes_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:quiz_app/quiz_app/core/router/app_router.gr.dart';
import '../../core/di/injection_container.dart';
import '../../domain/entities/quiz.dart';
import './bloc/category_quizzes_bloc.dart';

@RoutePage()
class CategoryQuizzesScreen extends StatelessWidget {
  final String category;
  const CategoryQuizzesScreen({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CategoryQuizzesBloc>()
        ..add(CategoryQuizzesEvent.loadQuizzes(category)),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.router.pop(),
          ),
          title: Text(category),
        ),
        body: BlocBuilder<CategoryQuizzesBloc, CategoryQuizzesState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox(),
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (quizzes, category) => _CategoryContent(quizzes: quizzes),
              error: (message) => Center(child: Text('Error: $message')),
            );
          },
        ),
      ),
    );
  }
}

class _CategoryContent extends StatelessWidget {
  final List<Quiz> quizzes;

  const _CategoryContent({required this.quizzes});

  @override
  Widget build(BuildContext context) {
    // Сортируем квизы по уровню
    final sortedQuizzes = [...quizzes]..sort((a, b) => a.level.compareTo(b.level));

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Заголовок как в дизайне
          Text(
            'Select Level',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // Список уровней
          Expanded(
            child: ListView.builder(
              itemCount: sortedQuizzes.length,
              itemBuilder: (context, index) {
                final quiz = sortedQuizzes[index];
                final isLocked = index > 0; // Первый уровень разблокирован, остальные заблокированы

                return _LevelItem(
                  quiz: quiz,
                  isLocked: isLocked,
                  onTap: () {
                    if (!isLocked) {
                      context.router.push(QuizDetailsScreen(quizId: quiz.id));
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelItem extends StatelessWidget {
  final Quiz quiz;
  final bool isLocked;
  final VoidCallback onTap;

  const _LevelItem({
    required this.quiz,
    required this.isLocked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: isLocked ? Colors.grey[100] : null,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isLocked ? Colors.grey[300] : Colors.blue[50],
          child: Text(
            'L${quiz.level}',
            style: TextStyle(
              color: isLocked ? Colors.grey[600] : Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          quiz.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isLocked ? Colors.grey[600] : Colors.black,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${quiz.questionCount ?? 5} questions',
              style: TextStyle(
                color: isLocked ? Colors.grey[500] : Colors.grey[700],
              ),
            ),
            if (isLocked) ...[
              const SizedBox(height: 4),
              const Text(
                'Complete previous levels',
                style: TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
        trailing: isLocked
            ? const Icon(Icons.lock, color: Colors.grey)
            : const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.blue),
        onTap: onTap,
      ),
    );
  }
}