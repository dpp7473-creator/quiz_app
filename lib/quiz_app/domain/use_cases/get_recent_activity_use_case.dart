// domain/use_cases/get_recent_activity_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/recent_activity.dart';

class GetRecentActivityUseCase {
  final QuizRepository repository;

  GetRecentActivityUseCase(this.repository);

  Future<List<RecentActivity>> call() {
    return repository.getRecentActivity();
  }
}