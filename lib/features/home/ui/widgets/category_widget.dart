import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/features/home/data/models/category_model.dart';

class CategoryWidget extends StatelessWidget {
  final CategoryModel category;

  const CategoryWidget(this.category, {super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Expanded(
      child: InkWell(
        onTap: () =>
            Navigator.of(context)
                .pushNamed(category.route, arguments: category),
        borderRadius: .circular(20),
        child: Container(
          padding: .all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: .circular(20),
            border: .all(color: category.accent.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Container(
                padding: .all(8),
                decoration: BoxDecoration(
                  color: category.accent.withValues(alpha: 0.12),
                  borderRadius: .circular(10),
                  border: .all(color: category.accent.withValues(alpha: 0.35)),
                ),
                child: Icon(category.icon, color: category.accent, size: 22),
              ),
              12.vGap,
              Text(
                category.title,
                maxLines: 2,
                overflow: .ellipsis,
                style: theme.textTheme.titleMedium,
              ),
              4.vGap,
              Text(category.subTitle),
            ],
          ),
        ),
      ),
    );
  }
}
