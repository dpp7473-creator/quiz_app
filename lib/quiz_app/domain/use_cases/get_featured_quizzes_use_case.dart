// domain/use_cases/get_featured_quizzes_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/quiz.dart';

class GetFeaturedQuizzesUseCase {
  final QuizRepository repository;

  GetFeaturedQuizzesUseCase(this.repository);

  Future<List<Quiz>> call() {
    return repository.getFeaturedQuizzes();
  }
}