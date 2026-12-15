import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';

class AppTypography {
  final BuildContext context;

  AppTypography(this.context);

  TextStyle get titleLarge => TextStyle(fontSize: context.responsive(22), fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.3);

  TextStyle get headlineSmall => TextStyle(fontSize: context.responsive(24), fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.25);

  TextStyle get headlineMedium => TextStyle(fontSize: context.responsive(28), fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.25);

  TextStyle get labelLarge => TextStyle(fontSize: context.responsive(14), fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.4, letterSpacing: 0.1);

  TextStyle get bodyLarge => TextStyle(fontSize: context.responsive(16), fontWeight: FontWeight.w400, color: AppColors.textPrimary, height: 1.5, letterSpacing: 0.15);

  TextStyle get titleSmall => TextStyle(fontSize: context.responsive(14), fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.4, letterSpacing: 0.1);

  TextStyle get titleMedium => TextStyle(fontSize: context.responsive(16), fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.4, letterSpacing: 0.15);

  TextStyle get labelSmall => TextStyle(fontSize: context.responsive(11), fontWeight: FontWeight.w600, color: AppColors.textSecondary, height: 1.3, letterSpacing: 0.5);

  TextStyle get bodySmall => TextStyle(fontSize: context.responsive(12), fontWeight: FontWeight.w400, color: AppColors.textSecondary, height: 1.45, letterSpacing: 0.4);

  TextStyle get bodyMedium => TextStyle(fontSize: context.responsive(14), fontWeight: FontWeight.w400, color: AppColors.textSecondary, height: 1.5, letterSpacing: 0.25);

  TextStyle get displaySmall => TextStyle(fontSize: context.responsive(36), fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.2, letterSpacing: -0.5);

  TextStyle get labelMedium => TextStyle(fontSize: context.responsive(12), fontWeight: FontWeight.w600, color: AppColors.textSecondary, height: 1.3, letterSpacing: 0.5);

  TextStyle get displayMedium => TextStyle(fontSize: context.responsive(45), fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.15, letterSpacing: -1);

  TextStyle get headlineLarge => TextStyle(fontSize: context.responsive(32), fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.2, letterSpacing: -0.5);

  TextStyle get displayLarge => TextStyle(fontSize: context.responsive(57), fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.12, letterSpacing: -1.5);
}
