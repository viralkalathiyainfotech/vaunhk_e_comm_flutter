import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/order_model.dart';
import '../../../shared/components/status_badge.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_card.dart';
import '../../../shared/widgets/custom_tab_bar.dart';
import '../controllers/orders_controller.dart';

/// Refund Status view covering all 4 Figma variants (`Processing`, `Completed`, `Cancelled`, `Failed`).
class RefundStatusView extends GetView<OrdersController> {
  const RefundStatusView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderNumber = (Get.arguments as String?) ?? '#VH-10394';
    final order = controller.getByOrderNumber(orderNumber);
    final baseRefund = order.refundDetails;

    if (baseRefund != null) {
      controller.demoRefundStatus.value = baseRefund.status;
    }

    return Scaffold(
      appBar: const CustomAppBar(title: 'Refund Status'),
      body: ResponsiveContainer(
        child: Obx(() {
          final status = controller.demoRefundStatus.value;
          final amount = baseRefund?.amountCad ?? order.totalCad;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTabBar(
                  isScrollable: true,
                  tabs: const ['Processing', 'Completed', 'Cancelled', 'Failed'],
                  selectedIndex: status.index,
                  onChanged: (i) =>
                      controller.demoRefundStatus.value = RefundStatus.values[i],
                ),
                const SizedBox(height: 16),
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            baseRefund?.refundId ?? 'RF-90214',
                            style: AppTextStyles.headingMd,
                          ),
                          RefundStatusBadge(status: status),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        CurrencyFormatter.formatCad(amount),
                        style: AppTextStyles.displayH4.copyWith(
                          color: status == RefundStatus.failed
                              ? AppColors.stateError
                              : AppColors.brandPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _statusMessage(status, order.paymentSummary),
                        style: AppTextStyles.paragraphSmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SETTLEMENT DETAILS',
                        style: AppTextStyles.paragraphMicroBold.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _row('Order Reference', order.orderNumber),
                      const SizedBox(height: 8),
                      _row(
                        'Destination',
                        baseRefund?.destinationAccount ?? order.paymentSummary,
                      ),
                      const SizedBox(height: 8),
                      _row(
                        'Initiated On',
                        baseRefund?.initiatedDate ?? order.placedDate,
                      ),
                      const SizedBox(height: 8),
                      _row(
                        'Settlement Window',
                        status == RefundStatus.completed
                            ? 'Settled'
                            : (baseRefund?.estimatedSettlement ??
                                '3–5 business days'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  String _statusMessage(RefundStatus status, String account) {
    return switch (status) {
      RefundStatus.processing =>
        'Your refund is currently being settled to $account. Allow 3–5 business days for your bank statement to reflect the credit.',
      RefundStatus.completed =>
        'Settlement completed. The full credit has been posted back to $account.',
      RefundStatus.cancelled =>
        'This refund request was withdrawn at your request prior to bank settlement.',
      RefundStatus.failed =>
        'Bank authorization could not complete settlement automatically. Contact atelier@vaunhk.com for manual wire assistance.',
    };
  }

  Widget _row(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.paragraphSmall),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.paragraphSmallBold,
          ),
        ),
      ],
    );
  }
}
