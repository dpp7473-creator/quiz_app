// core/di/injection_container.dart
import 'package:get_it/get_it.dart';
import '../../data/data_sources/mock_quiz_data_source.dart';
import '../../data/repositories/quiz_repository_impl.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../../domain/use_cases/get_user_progress_use_case.dart';
import '../../domain/use_cases/get_featured_quizzes_use_case.dart';
import '../../domain/use_cases/get_categories_use_case.dart';
import '../../domain/use_cases/get_quiz_details_use_case.dart';
import '../../domain/use_cases/get_leaderboard_use_case.dart';
import '../../domain/use_cases/get_user_profile_use_case.dart';
import '../../domain/use_cases/get_topic_mastery_use_case.dart';
import '../../domain/use_cases/get_recent_activity_use_case.dart';
import '../../domain/use_cases/get_quiz_questions_use_case.dart';
import '../../domain/use_cases/get_quizzes_by_category_use_case.dart';
import '../../presentation/category/bloc/category_quizzes_bloc.dart';
import '../../presentation/pages/home/bloc/home_bloc.dart';
import '../../presentation/pages/leaderboard/bloc/leaderboard_bloc.dart';
import '../../presentation/pages/profile/profile_bloc.dart';
import '../../presentation/pages/quiz/bloc/quiz_details_bloc.dart';
import '../../presentation/pages/quiz/quiz_bloc/quiz_play_bloc.dart';
import '../router/app_router.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // Router
  getIt.registerSingleton<AppRouter>(AppRouter());

  // Data sources
  getIt.registerLazySingleton<MockQuizDataSource>(() => MockQuizDataSource());

  // Repositories
  getIt.registerLazySingleton<QuizRepository>(
        () => QuizRepositoryImpl(getIt<MockQuizDataSource>()),
  );

  // Use cases
  getIt.registerLazySingleton(() => GetUserProgressUseCase(getIt()));
  getIt.registerLazySingleton(() => GetFeaturedQuizzesUseCase(getIt()));
  getIt.registerLazySingleton(() => GetCategoriesUseCase(getIt()));
  getIt.registerLazySingleton(() => GetQuizDetailsUseCase(getIt()));
  getIt.registerLazySingleton(() => GetLeaderboardUseCase(getIt()));
  getIt.registerLazySingleton(() => GetUserProfileUseCase(getIt()));
  getIt.registerLazySingleton(() => GetTopicMasteryUseCase(getIt()));
  getIt.registerLazySingleton(() => GetRecentActivityUseCase(getIt()));
  getIt.registerLazySingleton(() => GetQuizQuestionsUseCase(getIt()));
  getIt.registerLazySingleton(() => GetQuizzesByCategoryUseCase(getIt()));

  // Blocs
  getIt.registerFactory(() => HomeBloc(
    getIt<GetUserProgressUseCase>(),
    getIt<GetFeaturedQuizzesUseCase>(),
    getIt<GetCategoriesUseCase>(),
  ));

  getIt.registerFactory(() => QuizDetailsBloc(getIt<GetQuizDetailsUseCase>()));
  getIt.registerFactory(() => LeaderboardBloc(getIt<GetLeaderboardUseCase>()));
  getIt.registerFactory(() => ProfileBloc(
    getIt<GetUserProfileUseCase>(),
    getIt<GetTopicMasteryUseCase>(),
    getIt<GetRecentActivityUseCase>(),
  ));
  getIt.registerFactory(() => QuizPlayBloc(getIt<GetQuizQuestionsUseCase>()));
  getIt.registerFactory(() => CategoryQuizzesBloc(getIt<GetQuizzesByCategoryUseCase>()));
}