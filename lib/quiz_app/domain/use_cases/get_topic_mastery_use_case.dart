// domain/use_cases/get_topic_mastery_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/topic_mastery.dart';

class GetTopicMasteryUseCase {
  final QuizRepository repository;

  GetTopicMasteryUseCase(this.repository);

  Future<List<TopicMastery>> call() {
    return repository.getTopicMastery();
  }
}