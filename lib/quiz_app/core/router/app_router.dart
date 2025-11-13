// core/router/app_router.dart
import 'package:auto_route/auto_route.dart';

import 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Route,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: MainScreen.page,
      initial: true,
      children: [
        AutoRoute(page: HomeScreen.page),
        AutoRoute(page: LeaderboardScreen.page),
        AutoRoute(page: ProfileScreen.page),
      ],
    ),
    AutoRoute(page: QuizDetailsScreen.page),
    AutoRoute(page: QuizPlayScreen.page),
    AutoRoute(page: CategoryQuizzesScreen.page),
  ];
}