// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i8;
import 'package:flutter/material.dart' as _i9;
import 'package:quiz_app/main_screen.dart' as _i4;
import 'package:quiz_app/quiz_app/presentation/category/category_quizzes_screen.dart'
    as _i1;
import 'package:quiz_app/quiz_app/presentation/pages/home/home_screen.dart'
    as _i2;
import 'package:quiz_app/quiz_app/presentation/pages/leaderboard/leaderboard_screen.dart'
    as _i3;
import 'package:quiz_app/quiz_app/presentation/pages/profile/profile_screen.dart'
    as _i5;
import 'package:quiz_app/quiz_app/presentation/pages/quiz/quiz_details_screen.dart'
    as _i6;
import 'package:quiz_app/quiz_app/presentation/pages/quiz/quiz_play_screen.dart'
    as _i7;

/// generated route for
/// [_i1.CategoryQuizzesScreen]
class CategoryQuizzesScreen
    extends _i8.PageRouteInfo<CategoryQuizzesScreenArgs> {
  CategoryQuizzesScreen({
    required String category,
    _i9.Key? key,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         CategoryQuizzesScreen.name,
         args: CategoryQuizzesScreenArgs(category: category, key: key),
         initialChildren: children,
       );

  static const String name = 'CategoryQuizzesScreen';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CategoryQuizzesScreenArgs>();
      return _i1.CategoryQuizzesScreen(category: args.category, key: args.key);
    },
  );
}

class CategoryQuizzesScreenArgs {
  const CategoryQuizzesScreenArgs({required this.category, this.key});

  final String category;

  final _i9.Key? key;

  @override
  String toString() {
    return 'CategoryQuizzesScreenArgs{category: $category, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CategoryQuizzesScreenArgs) return false;
    return category == other.category && key == other.key;
  }

  @override
  int get hashCode => category.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i2.HomeScreen]
class HomeScreen extends _i8.PageRouteInfo<void> {
  const HomeScreen({List<_i8.PageRouteInfo>? children})
    : super(HomeScreen.name, initialChildren: children);

  static const String name = 'HomeScreen';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomeScreen();
    },
  );
}

/// generated route for
/// [_i3.LeaderboardScreen]
class LeaderboardScreen extends _i8.PageRouteInfo<void> {
  const LeaderboardScreen({List<_i8.PageRouteInfo>? children})
    : super(LeaderboardScreen.name, initialChildren: children);

  static const String name = 'LeaderboardScreen';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i3.LeaderboardScreen();
    },
  );
}

/// generated route for
/// [_i4.MainScreen]
class MainScreen extends _i8.PageRouteInfo<void> {
  const MainScreen({List<_i8.PageRouteInfo>? children})
    : super(MainScreen.name, initialChildren: children);

  static const String name = 'MainScreen';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i4.MainScreen();
    },
  );
}

/// generated route for
/// [_i5.ProfileScreen]
class ProfileScreen extends _i8.PageRouteInfo<void> {
  const ProfileScreen({List<_i8.PageRouteInfo>? children})
    : super(ProfileScreen.name, initialChildren: children);

  static const String name = 'ProfileScreen';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i5.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i6.QuizDetailsScreen]
class QuizDetailsScreen extends _i8.PageRouteInfo<QuizDetailsScreenArgs> {
  QuizDetailsScreen({
    _i9.Key? key,
    required String quizId,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         QuizDetailsScreen.name,
         args: QuizDetailsScreenArgs(key: key, quizId: quizId),
         initialChildren: children,
       );

  static const String name = 'QuizDetailsScreen';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuizDetailsScreenArgs>();
      return _i6.QuizDetailsScreen(key: args.key, quizId: args.quizId);
    },
  );
}

class QuizDetailsScreenArgs {
  const QuizDetailsScreenArgs({this.key, required this.quizId});

  final _i9.Key? key;

  final String quizId;

  @override
  String toString() {
    return 'QuizDetailsScreenArgs{key: $key, quizId: $quizId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! QuizDetailsScreenArgs) return false;
    return key == other.key && quizId == other.quizId;
  }

  @override
  int get hashCode => key.hashCode ^ quizId.hashCode;
}

/// generated route for
/// [_i7.QuizPlayScreen]
class QuizPlayScreen extends _i8.PageRouteInfo<QuizPlayScreenArgs> {
  QuizPlayScreen({
    _i9.Key? key,
    required String quizId,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         QuizPlayScreen.name,
         args: QuizPlayScreenArgs(key: key, quizId: quizId),
         initialChildren: children,
       );

  static const String name = 'QuizPlayScreen';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuizPlayScreenArgs>();
      return _i7.QuizPlayScreen(key: args.key, quizId: args.quizId);
    },
  );
}

class QuizPlayScreenArgs {
  const QuizPlayScreenArgs({this.key, required this.quizId});

  final _i9.Key? key;

  final String quizId;

  @override
  String toString() {
    return 'QuizPlayScreenArgs{key: $key, quizId: $quizId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! QuizPlayScreenArgs) return false;
    return key == other.key && quizId == other.quizId;
  }

  @override
  int get hashCode => key.hashCode ^ quizId.hashCode;
}
