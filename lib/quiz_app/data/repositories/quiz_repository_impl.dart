// data/repositories_impl/quiz_repository_impl.dart
import '../../domain/entities/category.dart';
import '../../domain/entities/quiz.dart';
import '../../domain/entities/quiz_question.dart';
import '../../domain/entities/recent_activity.dart';
import '../../domain/entities/topic_mastery.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/user_progress.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../../domain/entities/quiz_details.dart';
import '../../domain/entities/leaderboard_entry.dart';
import '../data_sources/mock_quiz_data_source.dart';
import '../models/user_progress_model.dart';
import '../models/quiz_model.dart';
import '../models/category_model.dart';
import '../models/quiz_details_model.dart';
import '../models/leaderboard_entry_model.dart';

class QuizRepositoryImpl implements QuizRepository {
  final MockQuizDataSource _dataSource;

  QuizRepositoryImpl(this._dataSource);

  @override
  Future<UserProgress> getUserProgress() async {
    final json = await _dataSource.getUserProgress();
    final model = UserProgressModel.fromJson(json);
    return model.toEntity();
  }

  @override
  Future<List<Quiz>> getFeaturedQuizzes() async {
    final jsonList = await _dataSource.getFeaturedQuizzes();
    return jsonList
        .map((json) => QuizModel.fromJson(json).toEntity())
        .toList();
  }

  @override
  Future<List<Category>> getCategories() async {
    final jsonList = await _dataSource.getCategories();
    return jsonList
        .map((json) => CategoryModel.fromJson(json).toEntity())
        .toList();
  }

  @override
  Future<List<Quiz>> getQuizzesByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // Для категории Design создаем квизы с уровнями
    if (category == 'Design') {
      return [
        const Quiz(
          id: '1',
          title: 'Color Theory Basics',
          description: 'Master the fundamentals of color theory',
          duration: 5,
          level: 1,
          category: 'Design',
          questionCount: 5,
        ),
        const Quiz(
          id: '2',
          title: 'Typography Essentials',
          description: 'Learn about fonts and typography',
          duration: 8,
          level: 2,
          category: 'Design',
          questionCount: 3,
        ),
        const Quiz(
          id: '3',
          title: 'Layout Principles',
          description: 'Understand layout and composition',
          duration: 10,
          level: 3,
          category: 'Design',
          questionCount: 7,
        ),
      ];
    }

    // Для других категорий
    return [
      const Quiz(
        id: '4',
        title: 'Data Analysis Basics',
        description: 'Introduction to data analysis',
        duration: 6,
        level: 1,
        category: 'Data Science',
        questionCount: 4,
      ),
    ];
  }

  @override
  Future<QuizDetails> getQuizDetails(String quizId) async {
    final json = await _dataSource.getQuizDetails(quizId);
    final model = QuizDetailsModel.fromJson(json);
    return model.toEntity();
  }

  @override
  Future<List<LeaderboardEntry>> getLeaderboard() async {
    final jsonList = await _dataSource.getLeaderboard();
    return jsonList
        .map((json) => LeaderboardEntryModel.fromJson(json).toEntity())
        .toList();
  }

  @override
  Future<UserProfile> getUserProfile() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const UserProfile(
      name: 'Alex Rivera',
      level: 12,
      rank: 7,
      totalPoints: 2850,
      badgesCount: 4,
      completedQuizzes: 24,
      currentXP: 150,
      nextLevelXP: 300,
    );
  }

  @override
  Future<List<TopicMastery>> getTopicMastery() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      const TopicMastery(topic: 'Design', percentage: 25),
      const TopicMastery(topic: 'Data Science', percentage: 50),
      const TopicMastery(topic: 'Technology', percentage: 100),
      const TopicMastery(topic: 'Pop Culture', percentage: 75),
    ];
  }

  @override
  Future<List<RecentActivity>> getRecentActivity() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      RecentActivity(
        quizName: 'Color Theory Basics',
        pointsEarned: 500,
        completedAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      RecentActivity(
        quizName: 'Typography Essentials',
        pointsEarned: 400,
        completedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      RecentActivity(
        quizName: 'Statistics 101',
        pointsEarned: 450,
        completedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];
  }

  @override
  Future<List<QuizQuestion>> getQuizQuestions(String quizId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      const QuizQuestion(
        id: '1',
        quizId: '1',
        question: 'What is the effect of adding black to a color?',
        options: [
          'Creates a tint',
          'Creates a shade',
          'Creates a tone',
          'Increases saturation',
        ],
        correctIndex: 1,
        timeLimit: 10,
      ),
      const QuizQuestion(
        id: '2',
        quizId: '1',
        question: 'What are primary colors?',
        options: [
          'Red, Yellow, Blue',
          'Green, Orange, Purple',
          'Black, White, Gray',
          'Pink, Brown, Teal',
        ],
        correctIndex: 0,
        timeLimit: 10,
      ),
    ];
  }
}