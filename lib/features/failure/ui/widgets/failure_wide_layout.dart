import 'package:flutter/material.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/widgets/title_widget.dart';
import 'package:voltix/features/failure/ui/widgets/failure_icon.dart';
import 'package:voltix/features/failure/ui/widgets/failure_retry_button.dart';

class FailureWideLayout extends StatelessWidget {
  final double maxWidth;
  final String title, message;
  final void Function()? onRetry;
  final String? retryButtonText;

  const FailureWideLayout({
    this.onRetry,
    required this.title,
    this.retryButtonText,
    required this.message,
    required this.maxWidth,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: .symmetric(
            vertical: context.responsive(48),
            horizontal: context.responsive(24),
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      FailureIcon(size: 100),
                      context.responsive(12).vGap,
                      TitleWidget(title: "Failed", isFailure: true),
                    ],
                  ),
                ),
                SizedBox(
                  height: context.responsive(200),
                  child: VerticalDivider(
                    width: 100,
                    thickness: 1,
                    color: theme.dividerColor,
                  ),
                ),
                Expanded(
                  flex: 6,
                  child: Column(
                    mainAxisAlignment: .center,
                    crossAxisAlignment: .start,
                    children: [
                      Text(title, style: theme.textTheme.titleMedium),
                      context.responsive(12).vGap,
                      Text(
                        message,
                        style: theme.textTheme.bodyLarge!.copyWith(
                          color: theme.colorScheme.onPrimary.withAlpha(200),
                        ),
                      ),
                      if (onRetry != null && retryButtonText != null) ...[
                        context.responsive(28).vGap,
                        FailureRetryButton(
                          onRetry: onRetry!,
                          text: retryButtonText!,
                          width: .infinity,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
