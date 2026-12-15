import 'package:flutter/material.dart';
import 'package:voltix/features/failure/ui/widgets/failure_wide_layout.dart';

class TabletFailureView extends StatelessWidget {
  final String title, message;
  final String? retryButtonText;
  final void Function()? onRetry;

  const TabletFailureView({
    this.onRetry,
    required this.title,
    this.retryButtonText,
    required this.message,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FailureWideLayout(
      maxWidth: 900,
      title: title,
      message: message,
      onRetry: onRetry,
      retryButtonText: retryButtonText,
    );
  }
}
