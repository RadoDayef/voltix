import 'package:flutter/material.dart';
import 'package:voltix/core/responsive/responsive_layout.dart';
import 'package:voltix/features/failure/ui/views/desktop_failure_view.dart';
import 'package:voltix/features/failure/ui/views/mobile_failure_view.dart';
import 'package:voltix/features/failure/ui/views/tablet_failure_view.dart';

class FailureScreen extends StatelessWidget {
  final String title;
  final void Function()? onRetry;
  final String? message, retryButtonText;

  const FailureScreen({
    this.onRetry,
    this.message,
    required this.title,
    this.retryButtonText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: MobileFailureView(
        title: title,
        message: message ?? "Something Went Wrong",
        onRetry: onRetry,
        retryButtonText: retryButtonText,
      ),
      tablet: TabletFailureView(
        title: title,
        message: message ?? "Something Went Wrong",
        onRetry: onRetry,
        retryButtonText: retryButtonText,
      ),
      desktop: DesktopFailureView(
        title: title,
        message: message ?? "Something Went Wrong",
        onRetry: onRetry,
        retryButtonText: retryButtonText,
      ),
    );
  }
}
