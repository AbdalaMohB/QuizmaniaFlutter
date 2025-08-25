import 'package:flutter/material.dart';
import 'package:intro_proj/components/auto_expanded.dart';
import 'package:intro_proj/modules/category/repository/trivia_categories.dart';
import 'package:intro_proj/resources/app_colors.dart';

class CategoryCard extends StatelessWidget {
  final TriviaCategory category;
  final Function onTap;

  const CategoryCard({required this.category, required this.onTap, super.key});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        onTap();
      },
      child: expandedHorizontal(
        child: Card(
          color: AppColors.highlights,
          child: Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: Text("${category.name}", textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}
