// domain/use_cases/get_quiz_questions_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/quiz_question.dart';

class GetQuizQuestionsUseCase {
  final QuizRepository repository;

  GetQuizQuestionsUseCase(this.repository);

  Future<List<QuizQuestion>> call(String quizId) {
    return repository.getQuizQuestions(quizId);
  }
}