// domain/use_cases/get_categories_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/category.dart';

class GetCategoriesUseCase {
  final QuizRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<List<Category>> call() {
    return repository.getCategories();
  }
}