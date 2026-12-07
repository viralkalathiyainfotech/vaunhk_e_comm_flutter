import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/currency_formatter.dart';

/// Shared order cost breakdown card used in Cart, Order Summary, Checkout, and Order Detail.
class CostSummaryCard extends StatelessWidget {
  const CostSummaryCard({
    super.key,
    required this.subtotalCad,
    this.shippingCad = 0.0,
    this.taxCad = 0.0,
    this.discountCad = 0.0,
    required this.totalCad,
    this.appliedPromoCode,
    this.itemCount,
    this.title = 'Order Summary',
  });

  final double subtotalCad;
  final double shippingCad;
  final double taxCad;
  final double discountCad;
  final double totalCad;
  final String? appliedPromoCode;
  final int? itemCount;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null && title!.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title!.toUpperCase(),
                  style: AppTextStyles.paragraphSmallBold.copyWith(
                    color: onSurface,
                    letterSpacing: 0.4,
                  ),
                ),
                if (itemCount != null)
                  Text(
                    '$itemCount ${itemCount == 1 ? 'item' : 'items'}',
                    style: AppTextStyles.paragraphMicro,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),
          ],
          _SummaryRow(
            label: 'Subtotal',
            value: CurrencyFormatter.formatCad(subtotalCad),
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Shipping (DHL Priority DDP)',
            value: shippingCad == 0
                ? 'COMPLIMENTARY'
                : CurrencyFormatter.formatCad(shippingCad),
            valueColor:
                shippingCad == 0 ? AppColors.stateSuccess : AppColors.textPrimary,
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Estimated GST/HST (13%)',
            value: CurrencyFormatter.formatCad(taxCad),
          ),
          if (discountCad > 0) ...[
            const SizedBox(height: 8),
            _SummaryRow(
              label: appliedPromoCode != null
                  ? 'Promo ($appliedPromoCode)'
                  : 'Discount',
              value: '-${CurrencyFormatter.formatCad(discountCad)}',
              valueColor: AppColors.brandPrimary,
            ),
          ],
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: AppTextStyles.paragraphDefaultBold.copyWith(
                  color: onSurface,
                ),
              ),
              Text(
                CurrencyFormatter.formatCad(totalCad),
                style: AppTextStyles.paragraphDefaultBold.copyWith(
                  color: AppColors.brandPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            style: AppTextStyles.paragraphSmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: AppTextStyles.paragraphSmallMedium.copyWith(
            color: valueColor ?? onSurface,
          ),
        ),
      ],
    );
  }
}
