import 'package:flutter/material.dart';
import 'package:voltix/core/extensions/context_extensions.dart';

class IconCardWidget extends StatelessWidget {
  final double size;
  final IconData icon;
  final bool withBasicColors;

  const IconCardWidget(
    this.icon, {
    this.size = 24,
    this.withBasicColors = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: .all(context.responsive(size * 0.5)),
      decoration: BoxDecoration(
        color: withBasicColors
            ? theme.colorScheme.primary
            : theme.colorScheme.secondary.withAlpha(25),
        borderRadius: .circular(size * 0.65),
        border: .all(
          color: withBasicColors
              ? theme.colorScheme.outline
              : theme.colorScheme.secondary.withAlpha(75),
        ),
      ),
      child: Icon(
        icon,
        size: size,
        color: withBasicColors
            ? theme.colorScheme.onPrimary
            : theme.colorScheme.secondary,
      ),
    );
  }
}
