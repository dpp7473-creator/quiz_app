// presentation/profile/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/quiz_app/presentation/pages/profile/profile_bloc.dart';
import '../../../core/di/injection_container.dart';
import '../../../domain/entities/recent_activity.dart';
import '../../../domain/entities/topic_mastery.dart';
import '../../../domain/entities/user_profile.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: BlocProvider(
        create: (context) => getIt<ProfileBloc>()..add(const ProfileEvent.load()),
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            return state.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (userProfile, topics, activities) => _ProfileContent(
                userProfile: userProfile,
                topics: topics,
                activities: activities,
              ),
              error: (message) => Center(child: Text('Error: $message')),
              initial: () => const SizedBox(),
            );
          },
        ),
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  final UserProfile userProfile;
  final List<TopicMastery> topics;
  final List<RecentActivity> activities;

  const _ProfileContent({
    required this.userProfile,
    required this.topics,
    required this.activities,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with user info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userProfile.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Level ${userProfile.level} • Rank #${userProfile.rank}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  // Share profile functionality
                },
                child: const Text('Share Profile'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Stats Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatItem(value: userProfile.totalPoints.toString(), label: 'Total Points'),
              _StatItem(value: userProfile.badgesCount.toString(), label: 'Badges'),
              _StatItem(value: userProfile.completedQuizzes.toString(), label: 'Completed'),
            ],
          ),
          const SizedBox(height: 24),

          // Level Progress
          Text(
            'Level Progress',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${userProfile.nextLevelXP - userProfile.currentXP} XP until Level ${userProfile.level + 1}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: userProfile.currentXP / userProfile.nextLevelXP,
            backgroundColor: Colors.grey[300],
            color: Colors.blue,
            minHeight: 8,
          ),
          const SizedBox(height: 8),
          Text(
            '${userProfile.currentXP}/${userProfile.nextLevelXP} XP',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Topics Mastered
          Text(
            'Topics Mastered',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...topics.map((topic) => _TopicProgress(topic: topic)),
          const SizedBox(height: 24),

          // Recent Activity
          Text(
            'Recent Activity',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...activities.map((activity) => _ActivityItem(activity: activity)),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}

class _TopicProgress extends StatelessWidget {
  final TopicMastery topic;

  const _TopicProgress({required this.topic});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(topic.topic),
          ),
          Expanded(
            flex: 5,
            child: LinearProgressIndicator(
              value: topic.percentage / 100,
              backgroundColor: Colors.grey[300],
              color: Colors.blue,
            ),
          ),
          Expanded(
            flex: 1,
            child: Text('${topic.percentage.round()}%'),
          ),
        ],
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final RecentActivity activity;

  const _ActivityItem({required this.activity});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: Colors.blue[50],
        child: const Icon(Icons.quiz, color: Colors.blue),
      ),
      title: Text(activity.quizName),
      subtitle: Text(_formatTime(activity.completedAt)),
      trailing: Text(
        '+${activity.pointsEarned} points',
        style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }
}