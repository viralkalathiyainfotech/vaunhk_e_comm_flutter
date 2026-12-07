import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_text_styles.dart';
import '../../data/models/order_model.dart';
import '../../data/models/product_model.dart';

/// Semantic status badge for Orders matching Figma tinted status pills (`steps/130/media_0.png`).
class OrderStatusBadge extends StatelessWidget {
  const OrderStatusBadge({
    super.key,
    required this.status,
  });

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, fg, bg) = switch (status) {
      OrderStatus.delivered => (
          'Delivered',
          AppColors.stateSuccess,
          AppColors.stateSuccess.withValues(alpha: 0.08),
        ),
      OrderStatus.inTransit => (
          'Order · On the way',
          AppColors.stateWarning,
          AppColors.stateWarning.withValues(alpha: 0.08),
        ),
      OrderStatus.pending => (
          'Order - Pending',
          AppColors.stateWarning,
          AppColors.stateWarning.withValues(alpha: 0.08),
        ),
      OrderStatus.cancelled => (
          'Cancelled',
          AppColors.stateError,
          AppColors.stateError.withValues(alpha: 0.08),
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.badge,
      ),
      child: Text(
        label,
        style: AppTextStyles.paragraphSmallMedium.copyWith(color: fg),
      ),
    );
  }
}

/// Refund state pill matching Figma Refund status views.
class RefundStatusBadge extends StatelessWidget {
  const RefundStatusBadge({
    super.key,
    required this.status,
  });

  final RefundStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, fg, bg) = switch (status) {
      RefundStatus.processing => (
          'Refund Processing',
          AppColors.stateWarning,
          AppColors.stateWarningSurface,
        ),
      RefundStatus.completed => (
          'Refund Completed',
          AppColors.stateSuccess,
          AppColors.stateSuccessSurface,
        ),
      RefundStatus.cancelled => (
          'Refund Cancelled',
          AppColors.textSecondary,
          AppColors.bgElevated,
        ),
      RefundStatus.failed => (
          'Refund Failed',
          AppColors.stateError,
          AppColors.stateErrorSurface,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.badge,
      ),
      child: Text(
        label,
        style: AppTextStyles.paragraphSmallMedium.copyWith(color: fg),
      ),
    );
  }
}

/// Product editorial badge matching Figma `ProductCardTag`.
class ProductTagBadge extends StatelessWidget {
  const ProductTagBadge({
    super.key,
    required this.badgeType,
  });

  final ProductBadgeType badgeType;

  @override
  Widget build(BuildContext context) {
    if (badgeType == ProductBadgeType.none) return const SizedBox.shrink();

    final (label, bg) = switch (badgeType) {
      ProductBadgeType.vaunhkCore => ('VAUNHK CORE', AppColors.badgeVaunhkCore),
      ProductBadgeType.newSeason => ('NEW SEASON', AppColors.badgeNewSeason),
      ProductBadgeType.sellingFast => ('SELLING FAST', AppColors.badgeSellingFast),
      ProductBadgeType.ss26Drop01 => ('SS26 DROP 01', AppColors.badgeSs26Drop),
      ProductBadgeType.atelierExclusive => (
          'ATELIER EXCLUSIVE',
          AppColors.badgeAtelierExclusive,
        ),
      ProductBadgeType.editorialPick => (
          'EDITORIAL PICK',
          AppColors.badgeEditorialPick,
        ),
      ProductBadgeType.limitedTo100 => (
          'LIMITED TO 100',
          AppColors.badgeLimitedEdition,
        ),
      ProductBadgeType.none => ('', Colors.transparent),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.badge,
      ),
      child: Text(
        label,
        style: AppTextStyles.uiBadge.copyWith(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: AppColors.textOnBrand,
        ),
      ),
    );
  }
}
