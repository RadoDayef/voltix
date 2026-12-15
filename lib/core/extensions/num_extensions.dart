import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:voltix/app/theming/app_colors.dart';

extension NumExtensions on num {
  /// Gaps
  SizedBox get hGap => SizedBox(width: toDouble());

  SizedBox get vGap => SizedBox(height: toDouble());

  SizedBox get squareGap => SizedBox(width: toDouble(), height: toDouble());

  /// Percent
  String toPercent([int fractionDigits = 0]) {
    return '${(this * 100).toStringAsFixed(fractionDigits)}%';
  }

  int get percentRounded => (this * 100).round();

  /// Durations
  Duration get day => Duration(days: toInt());

  Duration get sec => Duration(seconds: toInt());

  Duration get min => Duration(minutes: toInt());

  Duration get ms => Duration(milliseconds: toInt());

  /// Loading
  Widget get loading {
    return LoadingAnimationWidget.staggeredDotsWave(
      color: AppColors.secondary,
      size: toDouble(),
    );
  }
}
