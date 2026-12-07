import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Centralized typography scale matching the VAUNHK Figma `Inter Tight` system.
abstract final class AppTextStyles {
  static const String fontFamily = 'Inter Tight';

  // Display Scale
  static const TextStyle displayGiant = TextStyle(
    fontFamily: fontFamily,
    fontSize: 136,
    height: 120 / 136,
    fontWeight: FontWeight.w900,
    letterSpacing: -2.0,
    color: AppColors.textPrimary,
  );

  static const TextStyle displayHero = TextStyle(
    fontFamily: fontFamily,
    fontSize: 96,
    height: 88 / 96,
    fontWeight: FontWeight.w800,
    letterSpacing: -2.0,
    color: AppColors.textPrimary,
  );

  static const TextStyle displayH1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 64,
    height: 62 / 64,
    fontWeight: FontWeight.w800,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle displayH2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 48,
    height: 50 / 48,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle displayH3 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    height: 36 / 32,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.8,
    color: AppColors.textPrimary,
  );

  static const TextStyle displayH4 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    height: 28 / 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.4,
    color: AppColors.textPrimary,
  );

  // Mobile Title Variants
  static const TextStyle headingXl = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    height: 32 / 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingLg = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    height: 24 / 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  // Paragraph Scale
  static const TextStyle paragraphLead = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    height: 30 / 20,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle paragraphLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    height: 28 / 18,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle paragraphNav = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    height: 28 / 18,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle paragraphDefault = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 26 / 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle paragraphDefaultBold = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 26 / 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle paragraphSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textSecondary,
  );

  static const TextStyle paragraphSmallMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle paragraphSmallBold = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle paragraphMicro = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.2,
    color: AppColors.textSecondary,
  );

  static const TextStyle paragraphMicroMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle paragraphMicroBold = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
    color: AppColors.textPrimary,
  );

  // UI & Telemetry Scale
  static const TextStyle uiButtonLg = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 1.0,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.4,
    color: AppColors.textOnBrand,
  );

  static const TextStyle uiButtonSm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 1.0,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.2,
    color: AppColors.textOnBrand,
  );

  static const TextStyle uiNavLink = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 1.0,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle uiEyebrowItalic = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.italic,
    letterSpacing: 0.8,
    color: AppColors.brandPrimary,
  );

  static const TextStyle uiBadge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    height: 12 / 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: AppColors.textOnBrand,
  );

  static const TextStyle telemetryStat = TextStyle(
    fontFamily: fontFamily,
    fontSize: 56,
    height: 1.0,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.5,
    color: AppColors.textPrimary,
  );

  static const TextStyle telemetryLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 14 / 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.0,
    color: AppColors.textSecondary,
  );
}
