import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';

class ButtonWidget extends StatelessWidget {
  final Widget child;
  final void Function() onTap;

  const ButtonWidget({required this.onTap, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: .all(context.responsive(12)),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: .circular(context.responsive(12)),
          border: .all(color: AppColors.border),
        ),
        child: child,
      ),
    );
  }
}
