import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_text_styles.dart';
import 'custom_icon.dart';

enum CustomButtonVariant { primary, dark, outline, ghost, danger, accentLime }

enum CustomButtonSize { lg, md, sm }

/// Reusable VAUNHK CTA button matching Figma heights, typography, and sharp/8px variants.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = CustomButtonVariant.primary,
    this.size = CustomButtonSize.lg,
    this.fullWidth = true,
    this.isLoading = false,
    this.leadingIconAsset,
    this.trailingIconAsset,
    this.borderRadius,
    this.labelColor,
  });

  final String label;
  final VoidCallback? onPressed;
  final CustomButtonVariant variant;
  final CustomButtonSize size;
  final bool fullWidth;
  final bool isLoading;
  final String? leadingIconAsset;
  final String? trailingIconAsset;
  final BorderRadius? borderRadius;
  final Color? labelColor;

  double get _height {
    switch (size) {
      case CustomButtonSize.lg:
        return AppDimensions.buttonHeightLg;
      case CustomButtonSize.md:
        return AppDimensions.buttonHeightMd;
      case CustomButtonSize.sm:
        return AppDimensions.buttonHeightSm;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool enabled = onPressed != null && !isLoading;

    Color bg;
    Color fg;
    BorderSide? border;

    switch (variant) {
      case CustomButtonVariant.primary:
        bg = enabled ? AppColors.brandPrimary : AppColors.borderMedium;
        fg = AppColors.textOnBrand;
      case CustomButtonVariant.dark:
        bg = enabled ? AppColors.textPrimary : AppColors.borderMedium;
        fg = AppColors.textOnBrand;
      case CustomButtonVariant.outline:
        bg = Colors.transparent;
        fg = enabled ? AppColors.brandPrimary : AppColors.textMuted;
        border = BorderSide(
          color: enabled ? AppColors.borderSubtle : AppColors.borderSubtle,
          width: 1,
        );
      case CustomButtonVariant.ghost:
        bg = Colors.transparent;
        fg = enabled ? AppColors.textPrimary : AppColors.textMuted;
      case CustomButtonVariant.danger:
        bg = enabled ? AppColors.stateError : AppColors.borderMedium;
        fg = AppColors.textOnBrand;
      case CustomButtonVariant.accentLime:
        bg = enabled ? AppColors.accentLime : AppColors.borderMedium;
        fg = AppColors.textOnAccent;
    }

    final textStyle = (size == CustomButtonSize.sm
            ? AppTextStyles.uiButtonSm
            : AppTextStyles.uiButtonLg)
        .copyWith(color: fg);

    final radius = borderRadius ?? AppRadius.button;

    Widget content = isLoading
        ? SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(fg),
            ),
          )
        : Row(
            mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIconAsset != null) ...[
                CustomIcon(leadingIconAsset!, size: 18, color: fg),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle,
                ),
              ),
              if (trailingIconAsset != null) ...[
                const SizedBox(width: 8),
                CustomIcon(trailingIconAsset!, size: 18, color: fg),
              ],
            ],
          );

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: _height,
      child: Material(
        color: bg,
        borderRadius: radius,
        child: InkWell(
          onTap: enabled ? onPressed : null,
          borderRadius: radius,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: size == CustomButtonSize.sm ? 14 : 20,
            ),
            decoration: BoxDecoration(
              borderRadius: radius,
              border: border != null ? Border.fromBorderSide(border) : null,
            ),
            alignment: Alignment.center,
            child: content,
          ),
        ),
      ),
    );
  }
}
