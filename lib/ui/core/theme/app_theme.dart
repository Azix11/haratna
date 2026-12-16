import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  /// قريب من خط لوحات المحلات، للعناوين فقط.
  static const _signFont = 'Lalezar';
  static const _bodyFont = 'ReadexPro';

  static const _text = TextTheme(
    displayMedium: TextStyle(fontSize: 88, height: 1.2),
    headlineMedium: TextStyle(fontSize: 32, height: 1.3),
    headlineSmall: TextStyle(fontSize: 26, height: 1.3),
    titleLarge: TextStyle(
      fontSize: 20,
      height: 1.4,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      fontSize: 17,
      height: 1.5,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(fontSize: 17, height: 1.65),
    bodyMedium: TextStyle(fontSize: 15, height: 1.6),
    labelLarge: TextStyle(
      fontSize: 19,
      height: 1.3,
      fontWeight: FontWeight.w700,
    ),
    labelMedium: TextStyle(
      fontSize: 13,
      height: 1.3,
      fontWeight: FontWeight.w500,
    ),
  );

  static ThemeData light() {
    final base = _text.apply(
      fontFamily: _bodyFont,
      bodyColor: AppColors.green,
      displayColor: AppColors.green,
    );
    final text = base.copyWith(
      displayMedium: base.displayMedium?.copyWith(fontFamily: _signFont),
      headlineMedium: base.headlineMedium?.copyWith(fontFamily: _signFont),
      headlineSmall: base.headlineSmall?.copyWith(fontFamily: _signFont),
    );

    const scheme = ColorScheme.light(
      primary: AppColors.green,
      onPrimary: AppColors.white,
      secondary: AppColors.clay,
      onSecondary: AppColors.white,
      secondaryContainer: AppColors.mint,
      onSecondaryContainer: AppColors.green,
      surface: AppColors.paper,
      onSurface: AppColors.green,
      onSurfaceVariant: AppColors.greenMuted,
      outline: AppColors.greenMuted,
      outlineVariant: AppColors.beige,
      error: AppColors.error,
    );

    const buttonSize = Size.fromHeight(56);
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );

    return ThemeData(
      colorScheme: scheme,
      fontFamily: _bodyFont,
      textTheme: text,
      scaffoldBackgroundColor: AppColors.paper,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.clay,
          foregroundColor: AppColors.white,
          minimumSize: buttonSize,
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.green,
          minimumSize: buttonSize,
          shape: buttonShape,
          side: const BorderSide(color: AppColors.green, width: 1.5),
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.green,
          minimumSize: const Size(48, 48),
          textStyle: text.titleMedium,
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: AppColors.white,
        labelStyle: text.bodyLarge?.copyWith(color: AppColors.greenMuted),
        hintStyle: text.bodyMedium?.copyWith(color: AppColors.greenMuted),
        errorStyle: text.bodyMedium?.copyWith(color: AppColors.error),
        errorMaxLines: 2,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.green,
        contentTextStyle: text.bodyMedium?.copyWith(color: AppColors.white),
        behavior: SnackBarBehavior.floating,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.mint,
        labelTextStyle: WidgetStatePropertyAll(text.labelMedium),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.green
                : AppColors.greenMuted,
          ),
        ),
      ),
    );
  }
}
