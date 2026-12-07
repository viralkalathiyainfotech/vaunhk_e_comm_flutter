import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Subtle architectural shadows matching Figma elevated surfaces & bottom sheets.
abstract final class AppShadows {
  static const List<BoxShadow> none = [];

  static const List<BoxShadow> subtle = [
    BoxShadow(
      color: Color(0x0A0E1418),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0D0E1418),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> bottomBar = [
    BoxShadow(
      color: Color(0x0F0E1418),
      blurRadius: 12,
      offset: Offset(0, -2),
    ),
  ];

  static const List<BoxShadow> sheet = [
    BoxShadow(
      color: Color(0x1F0E1418),
      blurRadius: 24,
      offset: Offset(0, -6),
    ),
  ];

  static Border subtleBorder({Color color = AppColors.borderSubtle}) =>
      Border.all(color: color, width: 1.0);
}
