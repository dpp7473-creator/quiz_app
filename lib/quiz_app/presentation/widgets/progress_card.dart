// presentation/home/widgets/progress_card.dart
import 'package:flutter/material.dart';
import '../../domain/entities/user_progress.dart';

class ProgressCard extends StatelessWidget {
  final UserProgress userProgress;

  const ProgressCard({super.key, required this.userProgress});

  @override
  Widget build(BuildContext context) {
    final progress = userProgress.currentXP / userProgress.nextLevelXP;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Level ${userProgress.level}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[300],
              color: Colors.blue,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 8),
            Text(
              '${userProgress.currentXP}/${userProgress.nextLevelXP} XP',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}