import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/status_badge.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_card.dart';
import '../controllers/orders_controller.dart';

/// Return authorization & parcel inspection overview matching Figma Return Details screen.
class ReturnDetailsView extends GetView<OrdersController> {
  const ReturnDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderNumber = (Get.arguments as String?) ?? '#VH-10394';
    final order = controller.getByOrderNumber(orderNumber);
    final refund = order.refundDetails;

    return Scaffold(
      appBar: const CustomAppBar(title: 'Return Details'),
      body: ResponsiveContainer(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Return #${refund?.refundId ?? 'RT-2048'}',
                          style: AppTextStyles.headingMd,
                        ),
                        if (refund != null)
                          RefundStatusBadge(status: refund.status),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Order Reference: ${order.orderNumber}',
                      style: AppTextStyles.paragraphSmall,
                    ),
                    Text(
                      'Courier: DHL Express Return Pickup (Waybill ${order.trackingNumber})',
                      style: AppTextStyles.paragraphMicro,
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
                      'RETURN POLICY & INSPECTION CHECKLIST',
                      style: AppTextStyles.paragraphMicroBold.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Unworn garment verified with intact Atelier security seal',
                      style: AppTextStyles.paragraphSmall,
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '• Original dust bag & numbered tags enclosed',
                      style: AppTextStyles.paragraphSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '• Refund Credit: ${CurrencyFormatter.formatCad(refund?.amountCad ?? order.totalCad)}',
                      style: AppTextStyles.paragraphSmallBold.copyWith(
                        color: AppColors.brandPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              CustomButton(
                label: 'Track Refund Settlement',
                onPressed: () => Get.toNamed<void>(
                  Routes.refundStatus,
                  arguments: order.orderNumber,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
