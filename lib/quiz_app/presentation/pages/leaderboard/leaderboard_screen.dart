// presentation/leaderboard/leaderboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection_container.dart';
import '../../../domain/entities/leaderboard_entry.dart';
import './bloc/leaderboard_bloc.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LeaderboardBloc>()
        ..add(const LeaderboardEvent.loadLeaderboard()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Leaderboard'),
        ),
        body: BlocBuilder<LeaderboardBloc, LeaderboardState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox(),
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (leaderboard) => _LeaderboardContent(leaderboard: leaderboard),
              error: (message) => Center(child: Text('Error: $message')),
            );
          },
        ),
      ),
    );
  }
}

class _LeaderboardContent extends StatelessWidget {
  final List<LeaderboardEntry> leaderboard;

  const _LeaderboardContent({required this.leaderboard});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Weekly Contest',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text('Contest ends in'),
          Text(
            '4d 6h 20m',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _PrizeCard(place: 1, prize: '\$50'),
              _PrizeCard(place: 2, prize: '\$25'),
              _PrizeCard(place: 3, prize: '\$10'),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            'Top Participants',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...leaderboard.map((entry) => _LeaderboardItem(entry: entry)),
        ],
      ),
    );
  }
}

class _PrizeCard extends StatelessWidget {
  final int place;
  final String prize;

  const _PrizeCard({required this.place, required this.prize});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Top $place',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue),
          ),
          child: Text(
            prize,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ),
      ],
    );
  }
}

class _LeaderboardItem extends StatelessWidget {
  final LeaderboardEntry entry;

  const _LeaderboardItem({required this.entry});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getRankColor(entry.rank),
          child: Text(
            entry.rank.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(entry.name),
        trailing: Text(
          '${entry.points} points',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber;
      case 2:
        return Colors.grey;
      case 3:
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }
}