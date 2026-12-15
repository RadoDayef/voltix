import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/app/theming/app_typography.dart';
import 'package:voltix/core/extensions/context_extensions.dart';

class AppTheming {
  final BuildContext context;

  AppTheming(this.context);

  AppTypography get typography => AppTypography(context);

  ThemeData get theme => ThemeData(
    brightness: Brightness.dark,
    focusColor: Colors.transparent,
    hoverColor: Colors.transparent,
    splashColor: Colors.transparent,
    scaffoldBackgroundColor: AppColors.background,
    iconTheme: IconThemeData(
      color: AppColors.textPrimary,
      size: context.responsive(24),
    ),
    dividerTheme: DividerThemeData(
      color: AppColors.border,
      thickness: context.responsive(1),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.secondary),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.secondary),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: AppColors.primary,
        backgroundColor: AppColors.secondary,
        padding: .all(context.responsive(18)),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(context.responsive(16)),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.secondary,
        padding: .all(context.responsive(18)),
        side: BorderSide(color: AppColors.secondary),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(context.responsive(16)),
        ),
      ),
    ),
    textTheme: TextTheme(
      bodyLarge: typography.bodyLarge,
      bodySmall: typography.bodySmall,
      titleSmall: typography.titleSmall,
      bodyMedium: typography.bodyMedium,
      labelLarge: typography.labelLarge,
      titleLarge: typography.titleLarge,
      labelSmall: typography.labelSmall,
      titleMedium: typography.titleMedium,
      labelMedium: typography.labelMedium,
      displaySmall: typography.displaySmall,
      displayLarge: typography.displayLarge,
      headlineSmall: typography.headlineSmall,
      headlineLarge: typography.headlineLarge,
      displayMedium: typography.displayMedium,
      headlineMedium: typography.headlineMedium,
    ),
    colorScheme: ColorScheme(
      scrim: Colors.black,
      shadow: Colors.black,
      error: AppColors.error,
      tertiary: AppColors.lime,
      outline: AppColors.border,
      primary: AppColors.primary,
      surface: AppColors.surface,
      brightness: Brightness.dark,
      onTertiary: AppColors.primary,
      secondary: AppColors.secondary,
      onSecondary: AppColors.primary,
      inversePrimary: AppColors.info,
      onError: AppColors.textPrimary,
      onPrimary: AppColors.textPrimary,
      onSurface: AppColors.textPrimary,
      onInverseSurface: AppColors.primary,
      inverseSurface: AppColors.textPrimary,
      outlineVariant: AppColors.surfaceVariant,
      surfaceContainerHighest: AppColors.surfaceVariant,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      hintStyle: typography.bodySmall,
      prefixIconColor: AppColors.secondary,
      suffixIconColor: AppColors.secondary,
      labelStyle: typography.bodyMedium.copyWith(color: AppColors.secondary),
      errorBorder: OutlineInputBorder(
        borderRadius: .circular(context.responsive(12)),
        borderSide: BorderSide(color: AppColors.error),
      ),
      prefixIconConstraints: BoxConstraints(minWidth: context.responsive(50)),
      suffixIconConstraints: BoxConstraints(minWidth: context.responsive(50)),
      enabledBorder: OutlineInputBorder(
        borderRadius: .circular(context.responsive(12)),
        borderSide: BorderSide(color: AppColors.border),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: .circular(context.responsive(12)),
        borderSide: BorderSide(color: AppColors.error, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: .circular(context.responsive(12)),
        borderSide: BorderSide(color: AppColors.secondary, width: 2),
      ),
    ),
  );
}
