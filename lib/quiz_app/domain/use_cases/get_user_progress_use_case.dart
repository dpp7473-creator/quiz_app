// domain/use_cases/get_user_progress_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/user_progress.dart';

class GetUserProgressUseCase {
  final QuizRepository repository;

  GetUserProgressUseCase(this.repository);

  Future<UserProgress> call() {
    return repository.getUserProgress();
  }
}