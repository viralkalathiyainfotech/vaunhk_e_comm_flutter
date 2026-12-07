import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import 'custom_button.dart';
import 'custom_icon.dart';

/// Reusable empty state for Bag, Wishlist, Search Not Found, Orders, Addresses, and Payments.
class CustomEmptyState extends StatelessWidget {
  const CustomEmptyState({
    super.key,
    required this.title,
    required this.description,
    this.iconAsset,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String description;
  final String? iconAsset;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconAsset != null) ...[
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: AppColors.bgElevated,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: CustomIcon(
                    iconAsset!,
                    size: 28,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTextStyles.headingMd.copyWith(color: onSurface),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                textAlign: TextAlign.center,
                style: AppTextStyles.paragraphSmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 24),
                CustomButton(
                  label: actionLabel!,
                  onPressed: onAction,
                  fullWidth: false,
                  size: CustomButtonSize.md,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable inline or full-screen error state matching VAUNHK semantic red palette.
class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({
    super.key,
    required this.message,
    this.title = 'Unable to complete request',
    this.onRetry,
    this.retryLabel = 'Try again',
  });

  final String title;
  final String message;
  final VoidCallback? onRetry;
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.stateErrorSurface,
        border: Border.all(color: AppColors.stateError.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: AppTextStyles.paragraphSmallBold.copyWith(
              color: AppColors.stateError,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            style: AppTextStyles.paragraphMicro.copyWith(
              color: AppColors.stateError,
            ),
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 12),
            CustomButton(
              label: retryLabel,
              variant: CustomButtonVariant.danger,
              size: CustomButtonSize.sm,
              fullWidth: false,
              onPressed: onRetry,
            ),
          ],
        ],
      ),
    );
  }
}
