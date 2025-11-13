// domain/use_cases/get_user_profile_use_case.dart
import '../repositories/quiz_repository.dart';
import '../entities/user_profile.dart';

class GetUserProfileUseCase {
  final QuizRepository repository;

  GetUserProfileUseCase(this.repository);

  Future<UserProfile> call() {
    return repository.getUserProfile();
  }
}