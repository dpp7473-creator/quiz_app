// domain/use_cases/get_quizzes_by_category_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/quiz.dart';

class GetQuizzesByCategoryUseCase {
  final QuizRepository repository;

  GetQuizzesByCategoryUseCase(this.repository);

  Future<List<Quiz>> call(String category) {
    return repository.getQuizzesByCategory(category);
  }
}