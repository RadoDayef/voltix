import 'package:flutter/material.dart';

class FailureRetryButton extends StatelessWidget {
  final String text;
  final double width;
  final void Function() onRetry;

  const FailureRetryButton({
    required this.text,
    required this.width,
    required this.onRetry,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return SizedBox(
      width: width,
      child: OutlinedButton(
        onPressed: onRetry,
        style: OutlinedButton.styleFrom(
          foregroundColor: theme.colorScheme.error,
          backgroundColor: theme.colorScheme.error.withAlpha(16),
          side: BorderSide(color: theme.colorScheme.error.withAlpha(90)),
        ),
        child: Text(text),
      ),
    );
  }
}
