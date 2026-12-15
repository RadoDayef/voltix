import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';

class TabBarWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final void Function() onTap;
  final Color accent;

  const TabBarWidget(
    this.title, {
    required this.onTap,
    required this.isSelected,
    this.accent = AppColors.secondary,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Expanded(
      child: AnimatedOpacity(
        duration: 250.ms,
        opacity: isSelected ? 1 : 0.2,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: .all(context.responsive(12)),
            alignment: .center,
            decoration: BoxDecoration(
              color: isSelected ? accent.withValues(alpha: 0.10) : null,
              borderRadius: .circular(context.responsive(12)),
              border: .all(
                color: isSelected ? accent : AppColors.textPrimary,
                width: context.responsive(2),
              ),
            ),
            child: Text(
              title,
              style: theme.textTheme.titleSmall!.copyWith(
                color: isSelected ? accent : AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
