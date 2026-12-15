import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';

class AppTypography {
  final BuildContext context;

  AppTypography(this.context);

  TextStyle get titleLarge => TextStyle(
    height: 1.3,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    fontSize: context.responsive(22),
  );

  TextStyle get headlineSmall => TextStyle(
    height: 1.25,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    fontSize: context.responsive(24),
  );

  TextStyle get headlineMedium => TextStyle(
    height: 1.25,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    fontSize: context.responsive(28),
  );

  TextStyle get labelLarge => TextStyle(
    height: 1.4,
    letterSpacing: 0.1,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    fontSize: context.responsive(14),
  );

  TextStyle get bodyLarge => TextStyle(
    height: 1.5,
    letterSpacing: 0.15,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    fontSize: context.responsive(16),
  );

  TextStyle get titleSmall => TextStyle(
    height: 1.4,
    letterSpacing: 0.1,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    fontSize: context.responsive(14),
  );

  TextStyle get titleMedium => TextStyle(
    height: 1.4,
    letterSpacing: 0.15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    fontSize: context.responsive(16),
  );

  TextStyle get labelSmall => TextStyle(
    height: 1.3,
    letterSpacing: 0.5,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    fontSize: context.responsive(11),
  );

  TextStyle get bodySmall => TextStyle(
    height: 1.45,
    letterSpacing: 0.4,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    fontSize: context.responsive(12),
  );

  TextStyle get bodyMedium => TextStyle(
    height: 1.5,
    letterSpacing: 0.25,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    fontSize: context.responsive(14),
  );

  TextStyle get displaySmall => TextStyle(
    height: 1.2,
    letterSpacing: -0.5,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    fontSize: context.responsive(36),
  );

  TextStyle get labelMedium => TextStyle(
    height: 1.3,
    letterSpacing: 0.5,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    fontSize: context.responsive(12),
  );

  TextStyle get displayMedium => TextStyle(
    height: 1.15,
    letterSpacing: -1,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    fontSize: context.responsive(45),
  );

  TextStyle get headlineLarge => TextStyle(
    height: 1.2,
    letterSpacing: -0.5,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    fontSize: context.responsive(32),
  );

  TextStyle get displayLarge => TextStyle(
    height: 1.12,
    letterSpacing: -1.5,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    fontSize: context.responsive(57),
  );
}
