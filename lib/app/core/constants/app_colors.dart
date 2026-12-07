import 'package:flutter/material.dart';

/// Centralized color tokens extracted directly from the VAUNHK Figma Design System.
abstract final class AppColors {
  // Brand & Accents
  static const Color brandPrimary = Color(0xFF5A6F36);
  static const Color brandHover = Color(0xFFAB0558);
  static const Color brandSurface = Color(0x0F5A6F36); // 6% opacity of #5A6F36
  static const Color accentLime = Color(0xFFD6FB00);
  static const Color accentTeal = Color(0xFF0C2D36);
  static const Color accentTealLight = Color(0xFF16434F);

  // Surfaces & Backgrounds (Light)
  static const Color bgCanvas = Color(0xFFF9F9FB);
  static const Color bgSurface = Color(0xFFFFFFFF);
  static const Color bgElevated = Color(0xFFF2F3F6);
  static const Color bgMuted = Color(0xFFECEFF2);
  static const Color overlayScrim = Color(0x800E1418);

  // Typography (Light)
  static const Color textPrimary = Color(0xFF0E1418);
  static const Color textSecondary = Color(0xFF636C73);
  static const Color textMuted = Color(0xFF9BA3A9);
  static const Color textOnBrand = Color(0xFFFFFFFF);
  static const Color textOnAccent = Color(0xFF0E1418);

  // Borders & Dividers
  static const Color borderSubtle = Color(0xFFE8EAED);
  static const Color borderMedium = Color(0xFFCDD2D7);
  static const Color borderFocused = Color(0xFFD30A70);
  static const Color borderDark = Color(0xFF0E1418);

  // Semantic States
  static const Color stateSuccess = Color(0xFF059669);
  static const Color stateSuccessSurface = Color(0xFFECFDF5);
  static const Color stateWarning = Color(0xFFD97706);
  static const Color stateWarningSurface = Color(0xFFFFFBEB);
  static const Color stateError = Color(0xFFDC2626);
  static const Color stateErrorSurface = Color(0xFFFEF2F2);
  static const Color stateInfo = Color(0xFF2563EB);
  static const Color stateInfoSurface = Color(0xFFEFF6FF);

  // Dark Mode Palette
  static const Color darkBgCanvas = Color(0xFF071B20);
  static const Color darkBgSurface = Color(0xFF0C2D36);
  static const Color darkBgElevated = Color(0xFF16434F);
  static const Color darkBorder = Color(0xFF16434F);
  static const Color darkTextMain = Color(0xFFFFFFFF);
  static const Color darkTextSub = Color(0xFF9AB0B7);

  // Product Tag & Status Badge Colors (Exact Figma Tags)
  static const Color badgeVaunhkCore = Color(0xFF5A6F36);
  static const Color badgeNewSeason = Color(0xFF0800FB);
  static const Color badgeSellingFast = Color(0xFF00A906);
  static const Color badgeSs26Drop = Color(0xFF16434F);
  static const Color badgeAtelierExclusive = Color(0xFF2E4800);
  static const Color badgeEditorialPick = Color(0xFFFB6900);
  static const Color badgeLimitedEdition = Color(0xFF059669);
  static const Color badgeArchive = Color(0xFF0E1418);

  // Monochromatic Swatch Colors (Filter Sidebar & Product Variants)
  static const Color swatchObsidian = Color(0xFF0B0B0D);
  static const Color swatchCharcoal = Color(0xFF2D2E32);
  static const Color swatchSlate = Color(0xFF4F545C);
  static const Color swatchAsh = Color(0xFF8C929B);
  static const Color swatchStone = Color(0xFFC5C2BA);
  static const Color swatchEcru = Color(0xFFEBE7DF);
  static const Color swatchOpticWhite = Color(0xFFFFFFFF);
  static const Color swatchMidnightNavy = Color(0xFF141C2B);
  static const Color swatchOliveDrab = Color(0xFF5A6F36);
  static const Color swatchDeepMoss = Color(0xFF2E4800);
  static const Color swatchSand = Color(0xFFD2C6B2);
  static const Color swatchEspresso = Color(0xFF3B2B23);
  static const Color swatchOxblood = Color(0xFF4A181D);
  static const Color swatchSteelBlue = Color(0xFF16434F);

  // Order Status Colors
  static const Color orderDelivered = stateSuccess;
  static const Color orderInTransit = Color(0xFF16434F);
  static const Color orderPending = stateWarning;
  static const Color orderCancelled = stateError;
  static const Color orderRefundProcessing = stateWarning;
  static const Color orderRefundCompleted = stateSuccess;
}
