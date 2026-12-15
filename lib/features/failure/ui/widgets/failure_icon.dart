import 'package:flutter/material.dart';
import 'package:voltix/core/extensions/context_extensions.dart';

class FailureIcon extends StatelessWidget {
  final double? size;

  const FailureIcon({this.size, super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    final Widget bubble = Container(
      padding: .all(context.responsive(12)),
      decoration: BoxDecoration(
        shape: .circle,
        color: theme.colorScheme.error.withAlpha(16),
        border: .all(color: theme.colorScheme.error.withAlpha(90)),
      ),
      child: Icon(
        Icons.close_rounded,
        size: context.responsive(50),
        color: theme.colorScheme.error,
      ),
    );
    if (size == null) return bubble;
    return Container(
      width: context.responsive(size!),
      height: context.responsive(size!),
      margin: .all(25),
      child: bubble,
    );
  }
}
