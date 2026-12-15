import 'package:flutter/material.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/widgets/title_widget.dart';
import 'package:voltix/features/failure/ui/widgets/failure_icon.dart';
import 'package:voltix/features/failure/ui/widgets/failure_retry_button.dart';

class MobileFailureView extends StatelessWidget {
  final String title, message;
  final String? retryButtonText;
  final void Function()? onRetry;

  const MobileFailureView({
    this.onRetry,
    required this.title,
    this.retryButtonText,
    required this.message,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      mainAxisAlignment: .center,
      children: [
        FailureIcon(),
        context.responsive(8).vGap,
        TitleWidget(title: "Failed", isFailure: true),
        context.responsive(18).vGap,
        Text(title, textAlign: .center, style: theme.textTheme.titleLarge),
        context.responsive(8).vGap,
        Text(
          message,
          textAlign: .center,
          style: theme.textTheme.bodyMedium!.copyWith(
            color: theme.colorScheme.onSurface.withAlpha(170),
          ),
        ),
        if (onRetry != null && retryButtonText != null) ...[
          context.responsive(28).vGap,
          FailureRetryButton(
            onRetry: onRetry!,
            text: retryButtonText!,
            width: context.responsive(context.screenWidth * 0.8),
          ),
        ],
      ],
    );
  }
}
