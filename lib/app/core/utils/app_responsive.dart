import 'package:flutter/material.dart';
import '../constants/app_dimensions.dart';

/// Responsive breakpoint & adaptive scaling helper preserving Figma 440px design proportions.
abstract final class AppResponsive {
  static double screenWidth(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static double screenHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  static bool isSmallMobile(BuildContext context) =>
      screenWidth(context) < 375;

  static bool isMobile(BuildContext context) => screenWidth(context) < 600;

  static bool isTablet(BuildContext context) =>
      screenWidth(context) >= 600 && screenWidth(context) < 1024;

  static bool isDesktop(BuildContext context) => screenWidth(context) >= 1024;

  /// Scales linearly around the 440px Figma canvas while clamping to prevent awkward extremes.
  static double scaleWidth(BuildContext context, double figmaValue) {
    final width = screenWidth(context);
    final effective = width.clamp(320.0, 520.0);
    return figmaValue * (effective / AppDimensions.figmaWidth);
  }

  /// Dynamic product grid column count (2 on mobile, 3 on tablet, 4 on desktop).
  static int gridColumns(BuildContext context, {bool singleColumn = false}) {
    if (singleColumn) return isMobile(context) ? 1 : 2;
    if (isDesktop(context)) return 4;
    if (isTablet(context)) return 3;
    return 2;
  }

  /// Maximum centered width on tablet/desktop viewports so mobile-first screens stay crisp.
  static double contentMaxWidth(BuildContext context) {
    if (isDesktop(context)) return AppDimensions.desktopContentMaxWidth;
    if (isTablet(context)) return AppDimensions.tabletContentMaxWidth;
    return double.infinity;
  }

  /// Adaptive horizontal screen padding across breakpoints.
  static double horizontalPadding(BuildContext context) {
    if (isSmallMobile(context)) return 12.0;
    if (isTablet(context)) return 24.0;
    if (isDesktop(context)) return 32.0;
    return 16.0;
  }
}

/// Constrains page body cleanly on large screens while remaining edge-to-edge on phones.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth,
  });

  final Widget child;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    final limit = maxWidth ?? AppResponsive.contentMaxWidth(context);
    if (limit == double.infinity) return child;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: limit),
        child: child,
      ),
    );
  }
}



