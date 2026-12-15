import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/shared/widgets/curve_chart_widget.dart';
import 'package:voltix/features/math_lab/data/math_lab_repo.dart';

class BetaGraphWidget extends StatelessWidget {
  final double selectedX;
  final double selectedY;

  const BetaGraphWidget(this.selectedX, this.selectedY, {super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: .all(context.responsive(16)),
      decoration: BoxDecoration(
        borderRadius: .circular(context.responsive(16)),
        color: AppColors.surface,
        border: .all(color: AppColors.lime.withValues(alpha: 0.35)),
      ),
      child: selectedY > 25
          ? GraphTooLargeWidget(value: selectedY, accent: AppColors.lime)
          : FunctionCurveWidget(
              function: (x) => MathLabRepo.beta(x, selectedY),
              maxX: math.max(8.0, selectedX * 1.1),
              selectedX: selectedX,
              accent: AppColors.lime,
              labelStyle: theme.textTheme.labelSmall?.copyWith(
                color: AppColors.textMuted,
              ),
            ),
    );
  }
}

/*
  /// Previous Mafs-based graph implementation, kept for reference.
  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: .all(context.responsive(16)),
      decoration: BoxDecoration(
        borderRadius: .circular(context.responsive(16)),
        color: AppColors.surface,
        border: .all(color: AppColors.lime.withValues(alpha: 0.35)),
      ),
      child: selectedY > 25
          ? Center(
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Icon(Icons.show_chart_rounded, size: context.responsive(48), color: AppColors.lime),
                  12.vGap,
                  Text(
                    "Graph is too large to display",
                    textAlign: .center,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: AppColors.lime),
                  ),
                  8.vGap,
                  Text("${selectedY.toStringAsPrecision(4)} exceeds the graph limit of 25.", textAlign: .center, style: theme.textTheme.bodyMedium),
                  4.vGap,
                  Text("Try a smaller input value to visualize the curve.", textAlign: .center, style: theme.textTheme.bodySmall),
                ],
              ),
            )
          : Mafs(
              pan: true,
              zoom: true,
              viewBox: ViewBox(x: (0, math.max(8.0, selectedX * 1.1)), y: (0, 25), padding: 0.2),
              theme: MafsThemeData(axisColor: AppColors.textPrimary, labelColor: AppColors.textPrimary, foreground: AppColors.lime, gridColor: theme.dividerColor),
              children: [
                Coordinates.cartesian(),
                Plot.ofX(
                  weight: 2.5,
                  color: AppColors.lime,
                  y: (value) {
                    if (value <= 0) return double.nan;
                    final result = MathLabRepo.beta(value, selectedY);
                    if (!result.isFinite || result > 25) return double.nan;
                    return result;
                  },
                ),
                if (selectedX > 0 && selectedY > 0 && selectedX <= math.max(8.0, selectedX * 1.1) && MathLabRepo.beta(selectedX, selectedY).isFinite && MathLabRepo.beta(selectedX, selectedY) <= 25)
                  MafsPoint(x: selectedX, y: MathLabRepo.beta(selectedX, selectedY), color: AppColors.lime),
              ],
            ),
    );
  }
*/
