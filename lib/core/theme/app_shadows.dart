/// iOS Minimalist Shadow System
/// Based on STYLE_GUIDE.md

import 'package:flutter/material.dart';
import 'app_colors.dart';

/// iOS Minimalist Shadow System
class AppShadows {
  // =====================================================
  // CARD SHADOWS
  // =====================================================

  /// Light shadow for cards - subtle elevation
  static List<BoxShadow> card = [
    BoxShadow(
      color: const Color(0xFF2B2942).withOpacity(0.06),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  /// Medium shadow for elevated cards
  static List<BoxShadow> cardElevated = [
    BoxShadow(
      color: const Color(0xFF2B2942).withOpacity(0.10),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  // =====================================================
  // NAVBAR SHADOWS
  // =====================================================

  /// Shadow for bottom navigation bar
  static List<BoxShadow> navbar = [
    BoxShadow(
      color: const Color(0xFF2B2942).withOpacity(0.10),
      blurRadius: 30,
      offset: const Offset(0, 10),
    ),
  ];

  /// Shadow for top app bar
  static List<BoxShadow> appBar = [
    BoxShadow(
      color: const Color(0xFF2B2942).withOpacity(0.08),
      blurRadius: 12,
      offset: const Offset(0, 2),
    ),
  ];

  // =====================================================
  // BUTTON SHADOWS
  // =====================================================

  /// Shadow for primary buttons
  static List<BoxShadow> buttonPrimary = [
    BoxShadow(
      color: AppColors.primaryLight.withOpacity(0.2),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  /// Shadow for floating action button
  static List<BoxShadow> fab = [
    BoxShadow(
      color: AppColors.primaryLight.withOpacity(0.3),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];

  // =====================================================
  // DIALOG SHADOWS
  // =====================================================

  /// Shadow for modal dialogs/sheets
  static List<BoxShadow> dialog = [
    BoxShadow(
      color: const Color(0xFF2B2942).withOpacity(0.15),
      blurRadius: 40,
      offset: const Offset(0, 20),
    ),
  ];

  // =====================================================
  // SEMANTIC HELPERS
  // =====================================================

  /// Get shadow based on theme brightness
  static List<BoxShadow> cardForTheme(bool isDark) {
    if (isDark) {
      return [
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];
    }
    return card;
  }

  /// Get button shadow based on theme brightness
  static List<BoxShadow> buttonForTheme(bool isDark) {
    if (isDark) {
      return [
        BoxShadow(
          color: Colors.black.withOpacity(0.4),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ];
    }
    return buttonPrimary;
  }
}

/// Extension for BoxShadow with common patterns
extension AppShadowsBoxShadow on BoxShadow {
  /// Card shadow (light)
  static const cardLight = BoxShadow(
    color: Color(0x0F2B2942),
    blurRadius: 8,
    offset: Offset(0, 2),
  );

  /// Navbar shadow
  static const navbar = BoxShadow(
    color: Color(0x1A2B2942),
    blurRadius: 30,
    offset: Offset(0, 10),
  );

  /// Button shadow
  static const button = BoxShadow(
    color: Color(0x33000000),
    blurRadius: 12,
    offset: Offset(0, 4),
  );
}
