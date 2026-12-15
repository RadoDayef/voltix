import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/widgets/curve_chart_widget.dart';
import 'package:voltix/features/deadline_check/data/deadline_check_repo.dart';
import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_state.dart';

class DeadlineCurveCard extends StatelessWidget {
  final DeadlineCheckState state;

  const DeadlineCurveCard(this.state, {super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final double maxX = math.max(
      state.deadline * 1.6,
      state.percentile95 * 1.15,
    );

    return Container(
      padding: .fromLTRB(16, 16, 16, 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: .circular(context.responsive(20)),
        border: .all(color: AppColors.lime.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text("Finish time", style: theme.textTheme.titleMedium),
          context.responsive(12).vGap,
          FunctionCurveWidget(
            function: (x) =>
                DeadlineCheckRepo.gammaPdf(x, state.shape, state.rate),
            maxX: maxX,
            selectedX: state.deadline,
            maxY: _maxPdf(maxX),
            accent: AppColors.lime,
            shadeUntilX: state.deadline,
            markerX: state.deadline,
            markerColor: AppColors.secondary,
            showSelectedPoint: false,
            labelStyle: theme.textTheme.labelSmall?.copyWith(
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  double _maxPdf(double maxX) {
    double highest = 0;
    for (int i = 1; i <= 120; i++) {
      highest = math.max(
        highest,
        DeadlineCheckRepo.gammaPdf(maxX * i / 120, state.shape, state.rate),
      );
    }
    return highest > 0 ? highest * 1.15 : 1;
  }
}
