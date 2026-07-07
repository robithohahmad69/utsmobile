/// iOS Minimalist Typography System
/// Based on STYLE_GUIDE.md
/// Font: Plus Jakarta Sans (heading) + Inter (body) from google_fonts

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// iOS Typography Scale
class AppTextStyles {
  // =====================================================
  // FONT FAMILY
  // =====================================================

  /// Primary font family - Plus Jakarta Sans (headings)
  static const String fontFamily = 'Plus Jakarta Sans';

  /// Body font family - Inter
  static const String bodyFontFamily = 'Inter';

  /// Fallback to SF Pro on iOS
  static const String fallbackFontFamily = '.SF Pro Display';

  // =====================================================
  // TEXT STYLES - LIGHT MODE
  // =====================================================

  /// Large Title - 34w600, -0.3 spacing
  static TextStyle largeTitleLight = GoogleFonts.plusJakartaSans(
    fontSize: 34,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    color: AppColors.textPrimaryLight,
    height: 1.2,
  );

  /// Title 1 - 28w600
  static TextStyle title1Light = GoogleFonts.plusJakartaSans(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    color: AppColors.textPrimaryLight,
    height: 1.3,
  );

  /// Title 2 - 22w600
  static TextStyle title2Light = GoogleFonts.plusJakartaSans(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    color: AppColors.textPrimaryLight,
    height: 1.3,
  );

  /// Title 3 - 20w600
  static TextStyle title3Light = GoogleFonts.plusJakartaSans(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    color: AppColors.textPrimaryLight,
    height: 1.3,
  );

  /// Headline - 17w600, -0.3 spacing
  static TextStyle headlineLight = GoogleFonts.plusJakartaSans(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    color: AppColors.textPrimaryLight,
    height: 1.4,
  );

  /// Body - 15w400 (Inter font)
  static TextStyle bodyLight = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textPrimaryLight,
    height: 1.5,
  );

  /// Body Medium - 14w500 (Inter font)
  static TextStyle bodyMediumLight = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    color: AppColors.textPrimaryLight,
    height: 1.5,
  );

  /// Callout - 16w500
  static TextStyle calloutLight = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.2,
    color: AppColors.textPrimaryLight,
    height: 1.4,
  );

  /// Subheadline - 15w500
  static TextStyle subheadlineLight = GoogleFonts.plusJakartaSans(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.2,
    color: AppColors.textPrimaryLight,
    height: 1.4,
  );

  /// Footnote - 13w500 (Inter font)
  static TextStyle footnoteLight = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.2,
    color: AppColors.textPrimaryLight,
    height: 1.4,
  );

  /// Caption 1 - 12w500 (Inter font)
  static TextStyle caption1Light = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    color: AppColors.textPrimaryLight,
    height: 1.3,
  );

  /// Caption 2 - 11w500 (Inter font)
  static TextStyle caption2Light = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    color: AppColors.textPrimaryLight,
    height: 1.3,
  );

  /// Label - 10w500 (Inter font)
  static TextStyle labelLight = GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    color: AppColors.textPrimaryLight,
    height: 1.2,
  );

  /// Button - 16w600, -0.2 spacing
  static TextStyle buttonLight = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: AppColors.textPrimaryLight,
    height: 1.2,
  );

  // =====================================================
  // TEXT STYLES - DARK MODE
  // =====================================================

  /// Large Title - Dark
  static TextStyle largeTitleDark = largeTitleLight.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Title 1 - Dark
  static TextStyle title1Dark = title1Light.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Title 2 - Dark
  static TextStyle title2Dark = title2Light.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Title 3 - Dark
  static TextStyle title3Dark = title3Light.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Headline - Dark
  static TextStyle headlineDark = headlineLight.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Body - Dark
  static TextStyle bodyDark = bodyLight.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Body Medium - Dark
  static TextStyle bodyMediumDark = bodyMediumLight.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Callout - Dark
  static TextStyle calloutDark = calloutLight.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Subheadline - Dark
  static TextStyle subheadlineDark = subheadlineLight.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Footnote - Dark
  static TextStyle footnoteDark = footnoteLight.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Caption 1 - Dark
  static TextStyle caption1Dark = caption1Light.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Caption 2 - Dark
  static TextStyle caption2Dark = caption2Light.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Label - Dark
  static TextStyle labelDark = labelLight.copyWith(
    color: AppColors.textPrimaryDark,
  );

  /// Button - Dark
  static TextStyle buttonDark = buttonLight.copyWith(
    color: AppColors.textPrimaryDark,
  );

  // =====================================================
  // SECONDARY COLOR VARIANTS
  // =====================================================

  /// Headline Secondary - Light
  static TextStyle get headlineSecondaryLight =>
      headlineLight.copyWith(color: AppColors.textSecondaryLight);

  /// Headline Secondary - Dark
  static TextStyle get headlineSecondaryDark =>
      headlineDark.copyWith(color: AppColors.textSecondaryDark);

  /// Body Secondary - Light
  static TextStyle get bodySecondaryLight =>
      bodyLight.copyWith(color: AppColors.textSecondaryLight);

  /// Body Secondary - Dark
  static TextStyle get bodySecondaryDark =>
      bodyDark.copyWith(color: AppColors.textSecondaryDark);

  /// Caption Secondary - Light
  static TextStyle get captionSecondaryLight =>
      caption1Light.copyWith(color: AppColors.textSecondaryLight);

  /// Caption Secondary - Dark
  static TextStyle get captionSecondaryDark =>
      caption1Dark.copyWith(color: AppColors.textSecondaryDark);

  // =====================================================
  // HELPER METHODS
  // =====================================================

  /// Get text style based on brightness
  static TextStyle largeTitle(bool isDark) =>
      isDark ? largeTitleDark : largeTitleLight;

  static TextStyle title1(bool isDark) =>
      isDark ? title1Dark : title1Light;

  static TextStyle title2(bool isDark) =>
      isDark ? title2Dark : title2Light;

  static TextStyle title3(bool isDark) =>
      isDark ? title3Dark : title3Light;

  static TextStyle headline(bool isDark) =>
      isDark ? headlineDark : headlineLight;

  static TextStyle headlineSecondary(bool isDark) =>
      isDark ? headlineSecondaryDark : headlineSecondaryLight;

  static TextStyle body(bool isDark) =>
      isDark ? bodyDark : bodyLight;

  static TextStyle bodySecondary(bool isDark) =>
      isDark ? bodySecondaryDark : bodySecondaryLight;

  static TextStyle bodyMedium(bool isDark) =>
      isDark ? bodyMediumDark : bodyMediumLight;

  static TextStyle callout(bool isDark) =>
      isDark ? calloutDark : calloutLight;

  static TextStyle subheadline(bool isDark) =>
      isDark ? subheadlineDark : subheadlineLight;

  static TextStyle footnote(bool isDark) =>
      isDark ? footnoteDark : footnoteLight;

  static TextStyle caption1(bool isDark) =>
      isDark ? caption1Dark : caption1Light;

  static TextStyle caption2(bool isDark) =>
      isDark ? caption2Dark : caption2Light;

  static TextStyle captionSecondary(bool isDark) =>
      isDark ? captionSecondaryDark : captionSecondaryLight;

  static TextStyle label(bool isDark) =>
      isDark ? labelDark : labelLight;

  static TextStyle button(bool isDark) =>
      isDark ? buttonDark : buttonLight;
}
