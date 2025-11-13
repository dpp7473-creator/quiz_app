// presentation/home/widgets/stats_grid.dart
import 'package:flutter/material.dart';
import '../../domain/entities/user_progress.dart';

class StatsGrid extends StatelessWidget {
  final UserProgress userProgress;

  const StatsGrid({super.key, required this.userProgress});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _StatItem(
              title: 'Day Streak',
              value: userProgress.dayStreak.toString(),
              icon: Icons.local_fire_department,
            ),
            _StatItem(
              title: 'Total Points',
              value: userProgress.totalPoints.toString(),
              icon: Icons.emoji_events,
            ),
            _StatItem(
              title: 'Rank',
              value: userProgress.rank,
              icon: Icons.leaderboard,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatItem({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}