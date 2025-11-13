// domain/entities/category.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';

@freezed
class Category with _$Category {
  const factory Category({
    required String name,
    required int quizCount,
    required String icon,
  }) = _Category;

  // Дефолтные категории для инициализации
  factory Category.design() {
    return const Category(
      name: 'Design',
      quizCount: 24,
      icon: '🎨',
    );
  }

  factory Category.dataScience() {
    return const Category(
      name: 'Data Science',
      quizCount: 18,
      icon: '📊',
    );
  }

  factory Category.popCulture() {
    return const Category(
      name: 'Pop Culture',
      quizCount: 32,
      icon: '🎬',
    );
  }

  factory Category.technology() {
    return const Category(
      name: 'Technology',
      quizCount: 28,
      icon: '💻',
    );
  }
}

// Extension для дополнительной функциональности
extension CategoryX on Category {
  String get displayName => '$name ($quizCount)';

  bool get hasQuizzes => quizCount > 0;
}