import 'dart:math';

import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/features/reality_check/data/models/product.dart';
import 'package:voltix/features/reality_check/data/reality_check_repo.dart';

class CurveCardWidget extends StatelessWidget {
  const CurveCardWidget({required this.first, required this.second, super.key});

  final Product first;
  final Product second;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: .all(context.responsive(16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: .circular(context.responsive(20)),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            "What we believe about the true score",
            style: theme.textTheme.titleMedium,
          ),
          context.responsive(4).vGap,
          Text(
            "Narrow and tall = confident. Wide and flat = not enough votes yet.",
            style: theme.textTheme.bodySmall,
          ),
          context.responsive(12).vGap,
          SizedBox(
            height: context.responsive(160),
            width: .infinity,
            child: CustomPaint(
              painter: CurvePainter(
                first,
                second,
                theme.textTheme.labelSmall?.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CurvePainter extends CustomPainter {
  CurvePainter(this.first, this.second, this.labelStyle);

  final Product first;
  final Product second;
  final TextStyle? labelStyle;

  @override
  void paint(Canvas canvas, Size size) {
    final double axisHeight = 20;
    final int points = 200;
    final double height = size.height - axisHeight;

    final List<double> firstYs = [
      for (int i = 0; i <= points; i++) first.betaAt(i / points),
    ];
    final List<double> secondYs = [
      for (int i = 0; i <= points; i++) second.betaAt(i / points),
    ];
    final double top = max(firstYs.reduce(max), secondYs.reduce(max));

    void drawCurve(List<double> ys, Color color) {
      final Path path = Path()..moveTo(0, height);
      for (int i = 0; i <= points; i++) {
        path.lineTo(
          size.width * i / points,
          height - height * 0.95 * ys[i] / top,
        );
      }
      final Path line = Path.from(path);
      path
        ..lineTo(size.width, height)
        ..close();
      canvas.drawPath(path, Paint()..color = color.withValues(alpha: 0.22));
      canvas.drawPath(
        line,
        Paint()
          ..color = color
          ..style = .stroke
          ..strokeWidth = 2.5,
      );
    }

    drawCurve(firstYs, first.color);
    drawCurve(secondYs, second.color);

    canvas.drawLine(
      Offset(0, height),
      Offset(size.width, height),
      Paint()..color = AppColors.border,
    );
    for (final double t in [0.0, 0.25, 0.5, 0.75, 1.0]) {
      final TextPainter label = TextPainter(
        text: TextSpan(text: t.toPercent(), style: labelStyle),
        textDirection: .ltr,
      )..layout();
      final double x = (size.width * t - label.width / 2).clamp(
        0.0,
        size.width - label.width,
      );
      label.paint(canvas, Offset(x, height + 4));
    }
  }

  @override
  bool shouldRepaint(covariant CurvePainter old) => true;
}

extension _ProductBeta on Product {
  double betaAt(double x) =>
      RealityCheckRepo.betaPdf(x, likesWithPrior, dislikesWithPrior);
}
