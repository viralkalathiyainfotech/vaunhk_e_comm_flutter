import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/order_model.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_card.dart';
import '../../../shared/widgets/custom_icon.dart';

/// Order placed confirmation screen routing into Orders Tracking or back to Home.
class OrderConfirmationView extends StatelessWidget {
  const OrderConfirmationView({super.key});

  @override
  Widget build(BuildContext context) {
    final OrderModel? order = Get.arguments as OrderModel?;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      body: SafeArea(
        child: ResponsiveContainer(
          maxWidth: 500,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: const BoxDecoration(
                    color: AppColors.stateSuccessSurface,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const CustomIcon(AppIcons.circleCheck, size: 32),
                ),
                const SizedBox(height: 20),
                Text(
                  'ALLOCATION CONFIRMED',
                  style: AppTextStyles.uiEyebrowItalic,
                ),
                const SizedBox(height: 6),
                Text(
                  'Thank You For Your Order',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.displayH4.copyWith(color: onSurface),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your pieces are being inspected at our Atelier for complimentary DHL Express DDP dispatch.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.paragraphSmall,
                ),
                if (order != null) ...[
                  const SizedBox(height: 24),
                  CustomCard(
                    child: Column(
                      children: [
                        _row('Order Reference', order.orderNumber),
                        const SizedBox(height: 8),
                        _row('Estimated Delivery', order.estimatedDelivery),
                        const SizedBox(height: 8),
                        _row('Payment', order.paymentSummary),
                        const SizedBox(height: 8),
                        _row(
                          'Total Charged',
                          CurrencyFormatter.formatCad(order.totalCad),
                          highlight: true,
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 28),
                CustomButton(
                  label: 'Track Order',
                  onPressed: () {
                    if (order != null) {
                      Get.offNamed<void>(Routes.trackOrder, arguments: order);
                    } else {
                      Get.offNamed<void>(Routes.orders);
                    }
                  },
                ),
                const SizedBox(height: 12),
                CustomButton(
                  label: 'Continue Exploring',
                  variant: CustomButtonVariant.outline,
                  onPressed: () => Get.offAllNamed<void>(Routes.mainShell),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool highlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.paragraphSmall),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.paragraphSmallBold.copyWith(
              color: highlight ? AppColors.brandPrimary : AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
