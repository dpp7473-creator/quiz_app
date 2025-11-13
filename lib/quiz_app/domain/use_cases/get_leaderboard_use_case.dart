// domain/use_cases/get_leaderboard_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/leaderboard_entry.dart';

class GetLeaderboardUseCase {
  final QuizRepository repository;

  GetLeaderboardUseCase(this.repository);

  Future<List<LeaderboardEntry>> call() {
    return repository.getLeaderboard();
  }
}