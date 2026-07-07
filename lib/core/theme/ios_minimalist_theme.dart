/// iOS Minimalist Theme
/// Complete theme implementation for Flutter Material 3
/// Based on STYLE_GUIDE.md - Flat, border-based, no shadows

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';
import 'app_spacing.dart';

/// iOS Minimalist Theme Configuration
class IosMinimalistTheme {
  // =====================================================
  // LIGHT THEME
  // =====================================================

  static ThemeData get light {
    return ThemeData(
      // Material 3
      useMaterial3: true,

      // Color Scheme
      colorScheme: ColorScheme.light(
        primary: AppColors.primaryLight,
        onPrimary: AppColors.surfaceLight,
        surface: AppColors.surfaceLight,
        onSurface: AppColors.textPrimaryLight,
        surfaceContainerHighest: AppColors.backgroundLight,
        outline: AppColors.surface3Light,
        outlineVariant: AppColors.surface2Light,
      ),

      // Scaffold Background
      scaffoldBackgroundColor: AppColors.backgroundLight,

      // AppBar Theme
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.surfaceLight,
        foregroundColor: AppColors.textPrimaryLight,
        centerTitle: true,
        titleTextStyle: AppTextStyles.headlineLight,
        iconTheme: IconThemeData(
          color: AppColors.textPrimaryLight,
          size: AppSpacing.iconLarge,
        ),
        actionsIconTheme: IconThemeData(
          color: AppColors.textPrimaryLight,
          size: AppSpacing.iconMedium,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
          side: BorderSide(
            color: AppColors.surface3Light,
            width: AppSpacing.borderWidth,
          ),
        ),
        color: AppColors.surfaceLight,
        margin: const EdgeInsets.all(0),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(0, AppSpacing.buttonMinHeight),
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          ),
          backgroundColor: AppColors.primaryLight,
          foregroundColor: AppColors.surfaceLight,
          textStyle: AppTextStyles.buttonLight,
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, AppSpacing.buttonMinHeight),
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          ),
          foregroundColor: AppColors.statusOpen,
          textStyle: AppTextStyles.buttonLight,
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(0, AppSpacing.buttonMinHeight),
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
            side: BorderSide(
              color: AppColors.surface3Light,
              width: AppSpacing.borderWidth,
            ),
          ),
          foregroundColor: AppColors.primaryLight,
          textStyle: AppTextStyles.buttonLight,
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface1Light,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide(
            color: AppColors.statusOpen,
            width: AppSpacing.borderThickWidth,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide(
            color: AppColors.priorityHigh,
            width: AppSpacing.borderThickWidth,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide(
            color: AppColors.priorityHigh,
            width: AppSpacing.borderThickWidth,
          ),
        ),
        contentPadding: AppSpacing.inputPadding,
        hintStyle: AppTextStyles.bodyLight.copyWith(
          color: AppColors.textSecondaryLight,
        ),
        labelStyle: AppTextStyles.bodyMediumLight,
        errorStyle: AppTextStyles.caption1Light.copyWith(
          color: AppColors.priorityHigh,
        ),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 0,
        backgroundColor: AppColors.surfaceLight,
        selectedItemColor: AppColors.statusOpen,
        unselectedItemColor: AppColors.textSecondaryLight,
        selectedLabelStyle: AppTextStyles.caption1Light,
        unselectedLabelStyle: AppTextStyles.caption1Light,
        type: BottomNavigationBarType.fixed,
      ),

      // Icon Theme
      iconTheme: IconThemeData(
        color: AppColors.textPrimaryLight,
        size: AppSpacing.iconMedium,
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.surface2Light,
        thickness: AppSpacing.borderWidth,
        space: AppSpacing.lg,
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        elevation: 0,
        backgroundColor: AppColors.surfaceLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
          side: BorderSide(
            color: AppColors.surface3Light,
            width: AppSpacing.borderWidth,
          ),
        ),
        titleTextStyle: AppTextStyles.headlineLight,
        contentTextStyle: AppTextStyles.bodyLight,
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        elevation: 0,
        backgroundColor: AppColors.surfaceLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusDialog),
          ),
          side: BorderSide(
            color: AppColors.surface3Light,
            width: AppSpacing.borderWidth,
          ),
        ),
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        elevation: 0,
        backgroundColor: AppColors.surface1Light,
        labelStyle: AppTextStyles.bodyMediumLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
          side: BorderSide(
            color: AppColors.surface3Light,
            width: AppSpacing.borderWidth,
          ),
        ),
        side: BorderSide(
          color: AppColors.surface3Light,
          width: AppSpacing.borderWidth,
        ),
      ),

      // ListTile Theme
      listTileTheme: ListTileThemeData(
        contentPadding: AppSpacing.listPadding,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: AppColors.surface2Light,
            width: AppSpacing.borderWidth,
          ),
        ),
      ),
    );
  }

  // =====================================================
  // DARK THEME
  // =====================================================

  static ThemeData get dark {
    return ThemeData(
      // Material 3
      useMaterial3: true,

      // Color Scheme
      colorScheme: ColorScheme.dark(
        primary: AppColors.primaryDark,
        onPrimary: AppColors.surfaceDark,
        surface: AppColors.surfaceDark,
        onSurface: AppColors.textPrimaryDark,
        surfaceContainerHighest: AppColors.backgroundDark,
        outline: AppColors.surface4Dark,
        outlineVariant: AppColors.surface3Dark,
      ),

      // Scaffold Background
      scaffoldBackgroundColor: AppColors.backgroundDark,

      // AppBar Theme
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textPrimaryDark,
        centerTitle: true,
        titleTextStyle: AppTextStyles.headlineDark,
        iconTheme: IconThemeData(
          color: AppColors.textPrimaryDark,
          size: AppSpacing.iconLarge,
        ),
        actionsIconTheme: IconThemeData(
          color: AppColors.textPrimaryDark,
          size: AppSpacing.iconMedium,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
          side: BorderSide(
            color: AppColors.surface3Dark,
            width: AppSpacing.borderWidth,
          ),
        ),
        color: AppColors.surfaceDark,
        margin: const EdgeInsets.all(0),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(0, AppSpacing.buttonMinHeight),
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          ),
          backgroundColor: AppColors.primaryDark,
          foregroundColor: AppColors.surfaceDark,
          textStyle: AppTextStyles.buttonDark,
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, AppSpacing.buttonMinHeight),
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          ),
          foregroundColor: AppColors.statusOpen,
          textStyle: AppTextStyles.buttonDark,
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(0, AppSpacing.buttonMinHeight),
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
            side: BorderSide(
              color: AppColors.surface3Dark,
              width: AppSpacing.borderWidth,
            ),
          ),
          foregroundColor: AppColors.primaryDark,
          textStyle: AppTextStyles.buttonDark,
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface1Dark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide(
            color: AppColors.statusOpen,
            width: AppSpacing.borderThickWidth,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide(
            color: AppColors.priorityHigh,
            width: AppSpacing.borderThickWidth,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide(
            color: AppColors.priorityHigh,
            width: AppSpacing.borderThickWidth,
          ),
        ),
        contentPadding: AppSpacing.inputPadding,
        hintStyle: AppTextStyles.bodyDark.copyWith(
          color: AppColors.textSecondaryDark,
        ),
        labelStyle: AppTextStyles.bodyMediumDark,
        errorStyle: AppTextStyles.caption1Dark.copyWith(
          color: AppColors.priorityHigh,
        ),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 0,
        backgroundColor: AppColors.surfaceDark,
        selectedItemColor: AppColors.statusOpen,
        unselectedItemColor: AppColors.textSecondaryDark,
        selectedLabelStyle: AppTextStyles.caption1Dark,
        unselectedLabelStyle: AppTextStyles.caption1Dark,
        type: BottomNavigationBarType.fixed,
      ),

      // Icon Theme
      iconTheme: IconThemeData(
        color: AppColors.textPrimaryDark,
        size: AppSpacing.iconMedium,
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.surface2Dark,
        thickness: AppSpacing.borderWidth,
        space: AppSpacing.lg,
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        elevation: 0,
        backgroundColor: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
          side: BorderSide(
            color: AppColors.surface3Dark,
            width: AppSpacing.borderWidth,
          ),
        ),
        titleTextStyle: AppTextStyles.headlineDark,
        contentTextStyle: AppTextStyles.bodyDark,
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        elevation: 0,
        backgroundColor: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusDialog),
          ),
          side: BorderSide(
            color: AppColors.surface3Dark,
            width: AppSpacing.borderWidth,
          ),
        ),
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        elevation: 0,
        backgroundColor: AppColors.surface1Dark,
        labelStyle: AppTextStyles.bodyMediumDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
          side: BorderSide(
            color: AppColors.surface3Dark,
            width: AppSpacing.borderWidth,
          ),
        ),
        side: BorderSide(
          color: AppColors.surface3Dark,
          width: AppSpacing.borderWidth,
        ),
      ),

      // ListTile Theme
      listTileTheme: ListTileThemeData(
        contentPadding: AppSpacing.listPadding,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: AppColors.surface3Dark,
            width: AppSpacing.borderWidth,
          ),
        ),
      ),
    );
  }

  // =====================================================
  // HELPER METHODS
  // =====================================================

  /// Get theme based on brightness
  static ThemeData getTheme(Brightness brightness) {
    return brightness == Brightness.dark ? dark : light;
  }

  /// Check if current theme is dark
  static bool isDark(BuildContext context) {
    return MediaQuery.of(context).platformBrightness == Brightness.dark;
  }

  /// Get current theme
  static ThemeData of(BuildContext context) {
    return isDark(context) ? dark : light;
  }
}
