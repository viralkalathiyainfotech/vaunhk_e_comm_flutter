import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/models/order_model.dart';
import '../../../data/static_data/orders_static_data.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_card.dart';
import '../../../shared/widgets/custom_icon.dart';

/// 7-step vertical courier timeline matching Figma `Orders~All orders~Track Your Order` (`3847:44587`).
class TrackOrderView extends StatelessWidget {
  const TrackOrderView({super.key});

  @override
  Widget build(BuildContext context) {
    final OrderModel order =
        (Get.arguments as OrderModel?) ?? OrdersStaticData.initialOrders.first;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: const CustomAppBar(title: 'Track Your Order'),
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
                          order.orderNumber,
                          style: AppTextStyles.paragraphDefaultBold
                              .copyWith(color: onSurface),
                        ),
                        Text(
                          order.estimatedDelivery,
                          style: AppTextStyles.paragraphMicroBold.copyWith(
                            color: AppColors.brandPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Courier: ${order.carrier}',
                      style: AppTextStyles.paragraphSmall,
                    ),
                    Text(
                      'Waybill: ${order.trackingNumber}',
                      style: AppTextStyles.paragraphMicro,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'DISPATCH TIMELINE',
                style: AppTextStyles.paragraphMicroBold.copyWith(
                  color: AppColors.textMuted,
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 14),
              ...List.generate(order.trackingSteps.length, (i) {
                final step = order.trackingSteps[i];
                final isLast = i == order.trackingSteps.length - 1;
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 28,
                        child: Column(
                          children: [
                            Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                color: step.isCompleted
                                    ? AppColors.brandPrimary
                                    : AppColors.bgElevated,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: step.isCompleted
                                      ? AppColors.brandPrimary
                                      : AppColors.borderMedium,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: step.isCompleted
                                  ? const CustomIcon(
                                      AppIcons.checkWhite,
                                      size: 11,
                                    )
                                  : null,
                            ),
                            if (!isLast)
                              Expanded(
                                child: Container(
                                  width: 2,
                                  margin: const EdgeInsets.symmetric(vertical: 2),
                                  color: step.isCompleted
                                      ? AppColors.brandPrimary
                                      : AppColors.borderSubtle,
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                step.title,
                                style: AppTextStyles.paragraphSmallBold.copyWith(
                                  color: step.isCompleted
                                      ? onSurface
                                      : AppColors.textMuted,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                step.subtitle,
                                style: AppTextStyles.paragraphMicro,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                step.timestamp,
                                style: AppTextStyles.paragraphMicro.copyWith(
                                  color: step.isCurrent
                                      ? AppColors.brandPrimary
                                      : AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
