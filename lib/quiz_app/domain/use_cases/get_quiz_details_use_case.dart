// domain/use_cases/get_quiz_details_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/quiz_details.dart';

class GetQuizDetailsUseCase {
  final QuizRepository repository;

  GetQuizDetailsUseCase(this.repository);

  Future<QuizDetails> call(String quizId) {
    return repository.getQuizDetails(quizId);
  }
}