/// iOS Minimalist Color System
/// Based on STYLE_GUIDE.md

import 'package:flutter/material.dart';

/// Primary color palette for iOS Minimalist design
class AppColors {
  // =====================================================
  // PRIMARY PALETTE
  // =====================================================

  /// Light Mode Colors
  static const Color primaryLight = Color(0xFF000000); // Black
  static const Color surfaceLight = Color(0xFFFFFFFF); // White
  static const Color backgroundLight = Color(0xFFF2F2F7); // iOS Light Gray

  /// Dark Mode Colors
  static const Color primaryDark = Color(0xFFFFFFFF); // White
  static const Color surfaceDark = Color(0xFF1C1C1E); // iOS Dark
  static const Color backgroundDark = Color(0xFF000000); // Black

  // =====================================================
  // STYLE GUIDE COLORS
  // =====================================================

  /// Style Guide Background - #F4F3FA
  static const Color backgroundStyle = Color(0xFFF4F3FA);

  /// Style Guide Surface - #FFFFFF
  static const Color surfaceStyle = Color(0xFFFFFFFF);

  /// Style Guide Surface Alt - #F0EFF7
  static const Color surfaceAltStyle = Color(0xFFF0EFF7);

  /// Style Guide Orange (Done) - #FF9142
  static const Color orange = Color(0xFFFF9142);

  /// Style Guide Indigo (To Do) - #7B67F6
  static const Color indigo = Color(0xFF7B67F6);

  /// Style Guide Deep Purple (Pending) - #4C3F91
  static const Color deepPurple = Color(0xFF4C3F91);

  /// Style Guide Green (Complete) - #2ECC71
  static const Color green = Color(0xFF2ECC71);

  /// Style Guide Text Primary - #2B2942
  static const Color textPrimaryStyle = Color(0xFF2B2942);

  /// Style Guide Text Secondary - #9896A9
  static const Color textSecondaryStyle = Color(0xFF9896A9);

  /// Style Guide Border - #ECEAF5
  static const Color borderStyle = Color(0xFFECEAF5);

  /// Style Guide Gradient (Orange → Indigo)
  static const LinearGradient gradientStyle = LinearGradient(
    colors: [orange, indigo],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // =====================================================
  // STATUS COLORS
  // =====================================================

  /// Open status - Blue
  static const Color statusOpen = Color(0xFF3478F6);
  static const Color statusOpenBg = Color(0xFFEBF2FF);

  /// In Progress status - Orange
  static const Color statusInProgress = Color(0xFFFF9500);
  static const Color statusInProgressBg = Color(0xFFF3E5AB);

  /// Assigned status - Purple
  static const Color statusAssigned = Color(0xFF8B5CF6);
  static const Color statusAssignedBg = Color(0xFFEDE9FE);

  /// Closed status - Green
  static const Color statusClosed = Color(0xFF34C759);
  static const Color statusClosedBg = Color(0xFFE8F9ED);

  // =====================================================
  // PRIORITY COLORS
  // =====================================================

  static const Color priorityLow = Color(0xFF34C759); // Green
  static const Color priorityMedium = Color(0xFFFF9500); // Orange
  static const Color priorityHigh = Color(0xFFFF3B30); // Red
  static const Color priorityCritical = Color(0xFFFF2D55); // Pink

  // =====================================================
  // NEUTRAL GRAYS - LIGHT MODE
  // =====================================================

  /// Text colors - Light mode
  static const Color textPrimaryLight = Color(0xFF000000); // 100%
  static const Color textSecondaryLight = Color(0xFF6E6E73); // 70%
  static const Color textTertiaryLight = Color(0xFFAEAEB2); // 50%

  /// Surface colors - Light mode
  static const Color surface0Light = Color(0xFFFFFFFF); // White
  static const Color surface1Light = Color(0xFFF2F2F7); // Light Gray
  static const Color surface2Light = Color(0xFFE5E5EA); // Gray
  static const Color surface3Light = Color(0xFFD1D1D6); // Dark Gray

  // =====================================================
  // NEUTRAL GRAYS - DARK MODE
  // =====================================================

  /// Text colors - Dark mode
  static const Color textPrimaryDark = Color(0xFFFFFFFF); // 100%
  static const Color textSecondaryDark = Color(0xFF8E8E93); // 70%
  static const Color textTertiaryDark = Color(0xFF636366); // 50%

  /// Surface colors - Dark mode
  static const Color surface0Dark = Color(0xFF000000); // Black
  static const Color surface1Dark = Color(0xFF1C1C1E); // Dark
  static const Color surface2Dark = Color(0xFF2C2C2E); // Darker
  static const Color surface3Dark = Color(0xFF3A3A3C); // Even darker
  static const Color surface4Dark = Color(0xFF48484A); // Darkest

  // =====================================================
  // SEMANTIC HELPERS
  // =====================================================

  /// Get status color by status string
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return statusOpen;
      case 'assigned':
        return statusAssigned;
      case 'on progress':
      case 'onprogress':
        return statusInProgress;
      case 'closed':
        return statusClosed;
      default:
        return statusClosed;
    }
  }

  /// Get status background color by status string
  static Color getStatusBgColor(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return statusOpenBg;
      case 'assigned':
        return statusAssignedBg;
      case 'on progress':
      case 'onprogress':
        return statusInProgressBg;
      case 'closed':
        return statusClosedBg;
      default:
        return statusClosedBg;
    }
  }

  /// Get priority color by priority string
  static Color getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'low':
        return priorityLow;
      case 'medium':
        return priorityMedium;
      case 'high':
        return priorityHigh;
      case 'urgent':
      case 'critical':
        return priorityCritical;
      default:
        return priorityMedium;
    }
  }

  /// Get category color by category string
  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'hardware':
        return const Color(0xFF3478F6); // Blue
      case 'software':
        return const Color(0xFF34C759); // Green
      case 'network':
        return const Color(0xFF5856D6); // Purple
      default:
        return const Color(0xFF8E8E93); // Gray
    }
  }

  // =====================================================
  // PROGRESS RING COLORS (Business Logic)
  // =====================================================

  /// Get progress ring color based on completion percentage
  /// 0-25%: Red, 25-50%: Orange, 50-75%: Yellow, 75-100%: Green
  static Color getProgressColor(double percentage) {
    if (percentage >= 0.75) return green; // #2ECC71
    if (percentage >= 0.50) return const Color(0xFFFFB800); // Yellow
    if (percentage >= 0.25) return orange; // #FF9142
    return const Color(0xFFFF3B30); // Red
  }
}

/// Extension for getting theme-appropriate colors
extension AppColorsTheme on ColorScheme {
  /// Primary color (adapts to theme)
  Color get primary => brightness == Brightness.light
      ? AppColors.primaryLight
      : AppColors.primaryDark;

  /// Surface color (adapts to theme)
  Color get surface => brightness == Brightness.light
      ? AppColors.surfaceLight
      : AppColors.surfaceDark;

  /// Background color (adapts to theme)
  Color get background => brightness == Brightness.light
      ? AppColors.backgroundLight
      : AppColors.backgroundDark;

  /// Primary text color (adapts to theme)
  Color get textPrimary => brightness == Brightness.light
      ? AppColors.textPrimaryLight
      : AppColors.textPrimaryDark;

  /// Secondary text color (adapts to theme)
  Color get textSecondary => brightness == Brightness.light
      ? AppColors.textSecondaryLight
      : AppColors.textSecondaryDark;

  /// Tertiary text color (adapts to theme)
  Color get textTertiary => brightness == Brightness.light
      ? AppColors.textTertiaryLight
      : AppColors.textTertiaryDark;

  /// Surface 1 border color (adapts to theme)
  Color get surface1 => brightness == Brightness.light
      ? AppColors.surface1Light
      : AppColors.surface1Dark;

  /// Surface 2 border color (adapts to theme)
  Color get surface2 => brightness == Brightness.light
      ? AppColors.surface2Light
      : AppColors.surface2Dark;

  /// Surface 3 border color (adapts to theme)
  Color get surface3 => brightness == Brightness.light
      ? AppColors.surface3Light
      : AppColors.surface3Dark;
}
