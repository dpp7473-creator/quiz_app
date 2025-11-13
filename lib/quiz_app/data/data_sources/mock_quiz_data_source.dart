
class MockQuizDataSource {
  Future<Map<String, dynamic>> getUserProgress() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'level': 12,
      'current_xp': 150,
      'next_level_xp': 300,
      'day_streak': 7,
      'total_points': 1250,
      'rank': 'Gold',
    };
  }

  Future<List<Map<String, dynamic>>> getFeaturedQuizzes() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': '1',
        'title': 'Color Theory Basics',
        'description': 'Master the fundamentals of color theory and visual design principles.',
        'duration': 5,
        'level': 1,
        'category': 'Design',
        'question_count': 5,
      },
    ];
  }

  Future<List<Map<String, dynamic>>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {'name': 'Design', 'quiz_count': 24, 'icon': '🎨'},
      {'name': 'Data Science', 'quiz_count': 18, 'icon': '📊'},
      {'name': 'Pop Culture', 'quiz_count': 32, 'icon': '🎬'},
      {'name': 'Technology', 'quiz_count': 28, 'icon': '💻'},
    ];
  }

  Future<List<Map<String, dynamic>>> getQuizzesByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (category == 'Design') {
      return [
        {
          'id': '1',
          'title': 'Color Theory Basics',
          'description': 'Master the fundamentals of color theory',
          'duration': 5,
          'level': 1,
          'category': 'Design',
          'questionCount': 5,
        },
        {
          'id': '2',
          'title': 'Typography Essentials',
          'description': 'Learn about fonts and typography',
          'duration': 8,
          'level': 2,
          'category': 'Design',
          'questionCount': 3,
        },
        {
          'id': '3',
          'title': 'Layout Principles',
          'description': 'Understand layout and composition',
          'duration': 10,
          'level': 3,
          'category': 'Design',
          'questionCount': 7,
        },
      ];
    }

    return [
      {
        'id': '4',
        'title': 'Data Analysis Basics',
        'description': 'Introduction to data analysis',
        'duration': 6,
        'level': 1,
        'category': 'Data Science',
        'questionCount': 4,
      },
    ];
  }

  Future<Map<String, dynamic>> getQuizDetails(String quizId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'id': '1',
      'title': 'Color Theory Basics',
      'description': 'Master the fundamentals of color theory and visual design principles.',
      'level': 1,
      'question_count': 5,
      'time_per_question': 10,
      'points_per_answer': 100,
      'is_timed': true,
    };
  }

  Future<List<Map<String, dynamic>>> getLeaderboard() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {'rank': 1, 'name': 'Sarah Chen', 'points': 5240, 'prize': '\$50'},
      {'rank': 2, 'name': 'Marcus Cole', 'points': 4890, 'prize': '\$25'},
      {'rank': 3, 'name': 'Emma Zhang', 'points': 4650, 'prize': '\$10'},
      {'rank': 4, 'name': 'Liam Johnson', 'points': 4120, 'prize': null},
    ];
  }
}