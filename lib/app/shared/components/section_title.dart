import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_icons.dart';
import '../../core/constants/app_text_styles.dart';
import '../widgets/custom_icon.dart';

/// Editorial section heading matching Figma italic green eyebrow + bold uppercase title.
class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    required this.eyebrow,
    required this.title,
    this.centered = false,
    this.actionLabel,
    this.onActionTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
  });

  final String eyebrow;
  final String title;
  final bool centered;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    if (centered) {
      return Padding(
        padding: padding,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                eyebrow.toUpperCase(),
                textAlign: TextAlign.center,
                style: AppTextStyles.uiEyebrowItalic.copyWith(
                  fontSize: 16,
                  height: 24 / 16,
                  letterSpacing: 0,
                  color: AppColors.brandPrimary,
                ),
              ),
              Text(
                title.toUpperCase(),
                textAlign: TextAlign.center,
                style: AppTextStyles.displayH4.copyWith(
                  fontSize: 24,
                  height: 28 / 24,
                  fontWeight: FontWeight.w700,
                  color: onSurface,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eyebrow.toUpperCase(),
                  style: AppTextStyles.uiEyebrowItalic.copyWith(
                    fontSize: 16,
                    height: 24 / 16,
                    letterSpacing: 0,
                    color: AppColors.brandPrimary,
                  ),
                ),
                Text(
                  title.toUpperCase(),
                  style: AppTextStyles.displayH4.copyWith(
                    fontSize: 24,
                    height: 28 / 24,
                    fontWeight: FontWeight.w700,
                    color: onSurface,
                  ),
                ),
              ],
            ),
          ),
          if (actionLabel != null && onActionTap != null)
            InkWell(
              onTap: onActionTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      actionLabel!.toUpperCase(),
                      style: AppTextStyles.paragraphMicroBold.copyWith(
                        color: AppColors.brandPrimary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const CustomIcon(
                      AppIcons.chevronRightBrand,
                      size: 16,
                      color: AppColors.brandPrimary,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
