import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';

/// Minimal curve plot styled like the Reality Check distribution card:
/// filled area under the curve, stroked line, flat axis and a few x labels.
///
/// Supports an optional shaded [shadeUntilX] region and a [markerX] line,
/// used by prediction features such as Deadline Check.
class FunctionCurveWidget extends StatelessWidget {
  final double Function(double x) function;
  final double maxX;
  final double selectedX;
  final double maxY;
  final Color accent;
  final double height;
  final TextStyle? labelStyle;
  final double? shadeUntilX;
  final double? markerX;
  final bool showSelectedPoint;

  final Color? markerColor;

  const FunctionCurveWidget({
    required this.function,
    required this.maxX,
    required this.selectedX,
    required this.accent,
    required this.labelStyle,
    this.maxY = 25,
    this.height = 200,
    this.shadeUntilX,
    this.markerX,
    this.markerColor,
    this.showSelectedPoint = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: .infinity,
      child: CustomPaint(
        painter: FunctionCurvePainter(
          function: function,
          maxX: maxX,
          selectedX: selectedX,
          maxY: maxY,
          accent: accent,
          labelStyle: labelStyle,
          shadeUntilX: shadeUntilX,
          markerX: markerX,
          markerColor: markerColor,
          showSelectedPoint: showSelectedPoint,
        ),
      ),
    );
  }
}

class FunctionCurvePainter extends CustomPainter {
  FunctionCurvePainter({
    required this.function,
    required this.maxX,
    required this.selectedX,
    required this.maxY,
    required this.accent,
    required this.labelStyle,
    this.shadeUntilX,
    this.markerX,
    this.markerColor,
    this.showSelectedPoint = true,
  });

  final double Function(double x) function;
  final double maxX;
  final double selectedX;
  final double maxY;
  final Color accent;
  final TextStyle? labelStyle;
  final double? shadeUntilX;
  final double? markerX;
  final Color? markerColor;
  final bool showSelectedPoint;

  static const double _axisHeight = 20;
  static const double _topPadding = 8;
  static const int _points = 220;

  @override
  void paint(Canvas canvas, Size size) {
    final double height = size.height - _axisHeight - _topPadding;
    final double baseline = size.height - _axisHeight;
    final Path curve = Path();

    for (int i = 0; i <= _points; i++) {
      final double x = size.width * i / _points;
      final double raw = function(maxX * i / _points);
      final double value = (!raw.isFinite || raw <= 0)
          ? 0
          : math.min(raw, maxY);
      final double y = _topPadding + height - height * value / maxY;
      if (i == 0) {
        curve.moveTo(x, y);
      } else {
        curve.lineTo(x, y);
      }
    }

    final Path area = Path.from(curve)
      ..lineTo(size.width, baseline)
      ..lineTo(0, baseline)
      ..close();

    canvas.drawPath(
      area,
      Paint()
        ..color = accent.withValues(alpha: shadeUntilX == null ? 0.22 : 0.10),
    );

    if (shadeUntilX != null) {
      final double shadeWidth =
          (shadeUntilX! / maxX).clamp(0.0, 1.0) * size.width;
      canvas
        ..save()
        ..clipRect(Rect.fromLTRB(0, 0, shadeWidth, size.height))
        ..drawPath(area, Paint()..color = accent.withValues(alpha: 0.30))
        ..restore();
    }

    canvas.drawPath(
      curve,
      Paint()
        ..color = accent
        ..style = .stroke
        ..strokeWidth = 2.5
        ..strokeCap = .round
        ..strokeJoin = .round,
    );
    canvas.drawLine(
      Offset(0, baseline),
      Offset(size.width, baseline),
      Paint()..color = AppColors.border,
    );

    for (final double t in [0.0, 0.25, 0.5, 0.75, 1.0]) {
      final TextPainter label = TextPainter(
        text: TextSpan(text: _tickLabel(maxX * t), style: labelStyle),
        textDirection: .ltr,
      )..layout();
      final double x = (size.width * t - label.width / 2).clamp(
        0.0,
        math.max(0, size.width - label.width),
      );
      label.paint(canvas, Offset(x, baseline + 4));
    }

    if (markerX != null) {
      final double markerPosition =
          (markerX! / maxX).clamp(0.0, 1.0) * size.width;
      final Color lineColor = markerColor ?? accent;
      canvas.drawLine(
        Offset(markerPosition, _topPadding),
        Offset(markerPosition, baseline),
        Paint()
          ..color = lineColor.withValues(alpha: 0.55)
          ..strokeWidth = 1.5,
      );
      final double rawMarker = function(markerX!);
      if (rawMarker.isFinite && rawMarker >= 0) {
        final double value = math.min(rawMarker, maxY);
        final Offset point = Offset(
          markerPosition,
          _topPadding + height - height * value / maxY,
        );
        canvas.drawCircle(point, 6, Paint()..color = AppColors.surface);
        canvas.drawCircle(point, 4, Paint()..color = lineColor);
      }
    }

    if (showSelectedPoint) {
      final double rawSelected = function(selectedX);
      if (rawSelected.isFinite && rawSelected >= 0) {
        final double value = math.min(rawSelected, maxY);
        final Offset point = Offset(
          (selectedX / maxX).clamp(0.0, 1.0) * size.width,
          _topPadding + height - height * value / maxY,
        );
        canvas.drawCircle(point, 6, Paint()..color = AppColors.surface);
        canvas.drawCircle(point, 4, Paint()..color = accent);
      }
    }
  }

  String _tickLabel(double value) {
    if (value >= 10) return value.toStringAsFixed(0);
    final String label = value.toStringAsFixed(1);
    return label.endsWith('.0') ? label.substring(0, label.length - 2) : label;
  }

  @override
  bool shouldRepaint(covariant FunctionCurvePainter old) =>
      old.maxX != maxX ||
      old.selectedX != selectedX ||
      old.maxY != maxY ||
      old.accent != accent ||
      old.shadeUntilX != shadeUntilX ||
      old.markerX != markerX ||
      old.markerColor != markerColor ||
      old.showSelectedPoint != showSelectedPoint;
}

/// Shared accent-aware placeholder shown when a function exceeds the plot range.
class GraphTooLargeWidget extends StatelessWidget {
  final double value;
  final Color accent;

  const GraphTooLargeWidget({
    required this.value,
    required this.accent,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Icon(
            Icons.show_chart_rounded,
            size: context.responsive(48),
            color: accent,
          ),
          12.vGap,
          Text(
            "Graph is too large to display",
            textAlign: .center,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          8.vGap,
          Text(
            "${value.toStringAsPrecision(4)} exceeds the graph limit of 25.",
            textAlign: .center,
            style: theme.textTheme.bodyMedium,
          ),
          4.vGap,
          Text(
            "Try a smaller input value to visualize the curve.",
            textAlign: .center,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
