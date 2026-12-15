import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_state.dart';

Color deadlineStatusColor(DeadlineStatus status) => switch (status) {
  DeadlineStatus.safe => AppColors.lime,
  DeadlineStatus.tight => AppColors.warning,
  DeadlineStatus.risky => AppColors.error,
};

String _statusLabel(DeadlineStatus status) => switch (status) {
  DeadlineStatus.safe => "SAFE",
  DeadlineStatus.tight => "TIGHT",
  DeadlineStatus.risky => "RISKY",
};

class DeadlineProbabilityCard extends StatelessWidget {
  final DeadlineCheckState state;

  const DeadlineProbabilityCard(this.state, {super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color statusColor = deadlineStatusColor(state.status);

    return Container(
      padding: .all(context.responsive(16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: .circular(context.responsive(20)),
        border: .all(color: AppColors.lime.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text("CHANCE ON TIME", style: theme.textTheme.labelSmall),
          context.responsive(4).vGap,
          Row(
            children: [
              Text(
                "${state.probabilityPercent}%",
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: statusColor,
                  fontWeight: .bold,
                ),
              ),
              context.responsive(12).hGap,
              Container(
                padding: .symmetric(
                  horizontal: context.responsive(8),
                  vertical: context.responsive(3),
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: .circular(8),
                  border: .all(color: statusColor.withValues(alpha: 0.35)),
                ),
                child: Text(
                  _statusLabel(state.status),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          context.responsive(10).vGap,
          ClipRRect(
            borderRadius: .circular(8),
            child: LinearProgressIndicator(
              value: state.probability.clamp(0.0, 1.0),
              minHeight: 10,
              backgroundColor: AppColors.surfaceVariant,
              valueColor: AlwaysStoppedAnimation(statusColor),
            ),
          ),
          context.responsive(12).vGap,
          Text(state.verdict, style: theme.textTheme.titleMedium),
        ],
      ),
    );
  }
}
