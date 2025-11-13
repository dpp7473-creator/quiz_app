// domain/repositories/quiz_repository.dart
import '../entities/quiz.dart';
import '../entities/category.dart';
import '../entities/user_progress.dart';
import '../entities/quiz_details.dart';
import '../entities/leaderboard_entry.dart';
import '../entities/user_profile.dart';
import '../entities/topic_mastery.dart';
import '../entities/recent_activity.dart';
import '../entities/quiz_question.dart';

abstract class QuizRepository {
  Future<UserProgress> getUserProgress();
  Future<List<Quiz>> getFeaturedQuizzes();
  Future<List<Category>> getCategories();
  Future<List<Quiz>> getQuizzesByCategory(String category);
  Future<QuizDetails> getQuizDetails(String quizId);
  Future<List<LeaderboardEntry>> getLeaderboard();

  // Новые методы
  Future<UserProfile> getUserProfile();
  Future<List<TopicMastery>> getTopicMastery();
  Future<List<RecentActivity>> getRecentActivity();
  Future<List<QuizQuestion>> getQuizQuestions(String quizId);
}