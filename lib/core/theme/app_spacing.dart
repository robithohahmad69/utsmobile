/// iOS Minimalist Spacing System
/// Based on 4px grid system from STYLE_GUIDE.md

import 'package:flutter/widgets.dart';

/// iOS Minimalist Spacing Scale
class AppSpacing {
  // =====================================================
  // BASE SPACING (4px grid)
  // =====================================================

  /// Extra small - 4px (Tight elements)
  static const double xs = 4.0;

  /// Small - 8px (Related items)
  static const double sm = 8.0;

  /// Medium - 12px (Card padding)
  static const double md = 12.0;

  /// Large - 16px (Section spacing)
  static const double lg = 16.0;

  /// Extra large - 20px (Card internal padding)
  static const double xl = 20.0;

  /// Extra extra large - 24px (Major sections)
  static const double xxl = 24.0;

  // =====================================================
  // COMPONENT SPECIFIC PADDING
  // =====================================================

  /// Button padding: horizontal 24, vertical 14
  static const EdgeInsets buttonPadding =
      EdgeInsets.symmetric(horizontal: 24, vertical: 14);

  /// Card padding: all 20
  static const EdgeInsets cardPadding = EdgeInsets.all(20);

  /// Input padding: horizontal 16, vertical 14
  static const EdgeInsets inputPadding =
      EdgeInsets.symmetric(horizontal: 16, vertical: 14);

  /// List padding: horizontal 16, vertical 4
  static const EdgeInsets listPadding =
      EdgeInsets.symmetric(horizontal: 16, vertical: 4);

  /// Screen padding: horizontal 20
  static const EdgeInsets screenPadding =
      EdgeInsets.symmetric(horizontal: 20);

  /// Dialog padding: all 24
  static const EdgeInsets dialogPadding = EdgeInsets.all(24);

  /// Medium padding: all 12
  static const EdgeInsets mdPadding = EdgeInsets.all(12);

  /// Large padding: all 16
  static const EdgeInsets lgPadding = EdgeInsets.all(16);

  /// Extra large padding: all 20
  static const EdgeInsets xlPadding = EdgeInsets.all(20);

  // =====================================================
  // COMPONENT SPECIFIC SPACING
  // =====================================================

  /// Gap between related items
  static const double gapXs = 4.0;
  static const double gapSm = 8.0;
  static const double gapMd = 12.0;
  static const double gapLg = 16.0;
  static const double gapXl = 20.0;

  /// Minimum touch target (44px for iOS)
  static const double minTouchTarget = 44.0;

  /// Button minimum height
  static const double buttonMinHeight = 50.0;

  /// Card minimum height
  static const double cardMinHeight = 60.0;

  // =====================================================
  // BORDER RADIUS
  // =====================================================

  /// Card radius - 16px
  static const double radiusCard = 16.0;

  /// Button radius - 12px
  static const double radiusButton = 12.0;

  /// Dialog radius - 20px
  static const double radiusDialog = 20.0;

  /// Input radius - 12px
  static const double radiusInput = 12.0;

  /// Badge radius - 8px
  static const double radiusBadge = 8.0;

  /// FAB radius - 16px
  static const double radiusFab = 16.0;

  /// Small radius - 8px
  static const double radiusSmall = 8.0;

  // =====================================================
  // BORDER WIDTH
  // =====================================================

  /// Standard border width - 0.5px (iOS style)
  static const double borderWidth = 0.5;

  /// Thick border width - 1px
  static const double borderThickWidth = 1.0;

  // =====================================================
  // ICON SIZES
  // =====================================================

  /// Small icon - 16px
  static const double iconSmall = 16.0;

  /// Medium icon - 20px
  static const double iconMedium = 20.0;

  /// Large icon - 24px
  static const double iconLarge = 24.0;

  /// Extra large icon - 32px
  static const double iconXLarge = 32.0;

  // =====================================================
  // HELPER METHODS
  // =====================================================

  /// Get border radius for specific component type
  static double radiusFor(String type) {
    switch (type.toLowerCase()) {
      case 'card':
        return radiusCard;
      case 'button':
        return radiusButton;
      case 'dialog':
        return radiusDialog;
      case 'input':
        return radiusInput;
      case 'badge':
        return radiusBadge;
      case 'fab':
        return radiusFab;
      default:
        return radiusCard;
    }
  }

  /// Create symmetric vertical spacing
  static SizedBox vertical(double space) => SizedBox(height: space);

  /// Create symmetric horizontal spacing
  static SizedBox horizontal(double space) => SizedBox(width: space);

  /// Pre-defined spacing widgets
  static const SizedBox vxs = SizedBox(height: xs);
  static const SizedBox vsm = SizedBox(height: sm);
  static const SizedBox vmd = SizedBox(height: md);
  static const SizedBox vlg = SizedBox(height: lg);
  static const SizedBox vxl = SizedBox(height: xl);
  static const SizedBox vxxl = SizedBox(height: xxl);

  static const SizedBox hxs = SizedBox(width: xs);
  static const SizedBox hsm = SizedBox(width: sm);
  static const SizedBox hmd = SizedBox(width: md);
  static const SizedBox hlg = SizedBox(width: lg);
  static const SizedBox hxl = SizedBox(width: xl);
  static const SizedBox hxxl = SizedBox(width: xxl);
}

/// Extension for EdgeInsets with common patterns
extension AppSpacingEdgeInsets on EdgeInsets {
  /// Card padding (all 20)
  static const card = EdgeInsets.all(20);

  /// Screen horizontal padding (20)
  static const screenH = EdgeInsets.symmetric(horizontal: 20);

  /// Screen vertical padding (20)
  static const screenV = EdgeInsets.symmetric(vertical: 20);

  /// Button padding (h24, v14)
  static const button = EdgeInsets.symmetric(horizontal: 24, vertical: 14);

  /// Input padding (h16, v14)
  static const input = EdgeInsets.symmetric(horizontal: 16, vertical: 14);

  /// List item padding (h16, v4)
  static const listItem = EdgeInsets.symmetric(horizontal: 16, vertical: 4);
}
