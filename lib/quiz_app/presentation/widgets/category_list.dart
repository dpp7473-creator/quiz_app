// presentation/home/widgets/category_list.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/quiz_app/core/router/app_router.gr.dart';
import '../../domain/entities/category.dart';
import 'category_item.dart';

class CategoryList extends StatelessWidget {
  final List<Category> categories;

  const CategoryList({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Text(
            'Categories',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...categories.map((category) => CategoryItem(
          category: category,
          onTap: () {
            context.pushRoute(CategoryQuizzesScreen(category: category.name) as PageRouteInfo);

          },
        )),
        const SizedBox(height: 16),
      ],
    );
  }
}