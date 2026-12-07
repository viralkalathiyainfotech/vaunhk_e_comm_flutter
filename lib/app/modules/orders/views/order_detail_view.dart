import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/order_model.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/cost_summary_card.dart';
import '../../../shared/components/status_badge.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_card.dart';
import '../../../shared/widgets/custom_image.dart';
import '../controllers/orders_controller.dart';

/// Complete Order Detail overview matching Figma `3847:44288`.
class OrderDetailView extends GetView<OrdersController> {
  const OrderDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderNumber = (Get.arguments as String?) ?? '#VH-10428';
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: CustomAppBar(title: 'Order $orderNumber'),
      body: ResponsiveContainer(
        child: Obx(() {
          final order = controller.getByOrderNumber(orderNumber);
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.orderNumber,
                              style: AppTextStyles.headingMd
                                  .copyWith(color: onSurface),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Placed on ${order.placedDate}',
                              style: AppTextStyles.paragraphSmall,
                            ),
                          ],
                        ),
                      ),
                      OrderStatusBadge(status: order.status),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'ARTIFACTS',
                  style: AppTextStyles.paragraphMicroBold.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 8),
                CustomCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: Column(
                    children: List.generate(order.items.length, (i) {
                      final item = order.items[i];
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Row(
                              children: [
                                CustomImage(
                                  item.imageAsset,
                                  width: 72,
                                  height: 92,
                                  borderRadius: AppRadius.card,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.collection,
                                        style: AppTextStyles.paragraphMicro
                                            .copyWith(color: AppColors.textMuted),
                                      ),
                                      Text(
                                        item.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.paragraphSmallMedium
                                            .copyWith(color: onSurface),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Size ${item.size} · ${item.color}',
                                        style: AppTextStyles.paragraphMicro,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        CurrencyFormatter.formatCad(
                                          item.priceCad,
                                        ),
                                        style: AppTextStyles.paragraphSmallBold
                                            .copyWith(
                                          color: AppColors.brandPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (i < order.items.length - 1) const Divider(height: 1),
                        ],
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 16),
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DELIVERY & PAYMENT',
                        style: AppTextStyles.paragraphMicroBold.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        order.shippingAddress.recipientName,
                        style: AppTextStyles.paragraphSmallBold,
                      ),
                      Text(
                        order.shippingAddress.singleLineAddress,
                        style: AppTextStyles.paragraphSmall,
                      ),
                      const SizedBox(height: 10),
                      const Divider(height: 1),
                      const SizedBox(height: 10),
                      Text(
                        'Payment: ${order.paymentSummary}',
                        style: AppTextStyles.paragraphSmallMedium,
                      ),
                      Text(
                        'Courier: ${order.carrier}',
                        style: AppTextStyles.paragraphMicro,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                CostSummaryCard(
                  subtotalCad: order.subtotalCad,
                  shippingCad: order.shippingCad,
                  taxCad: order.taxCad,
                  discountCad: order.discountCad,
                  totalCad: order.totalCad,
                  itemCount: order.totalItemCount,
                ),
                const SizedBox(height: 20),
                if (order.status != OrderStatus.cancelled) ...[
                  CustomButton(
                    label: 'Track Shipment',
                    onPressed: () => Get.toNamed<void>(
                      Routes.trackOrder,
                      arguments: order,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                if (order.status == OrderStatus.pending ||
                    order.status == OrderStatus.inTransit)
                  CustomButton(
                    label: 'Cancel Order / Items',
                    variant: CustomButtonVariant.outline,
                    onPressed: () => Get.toNamed<void>(
                      Routes.selectCancellation,
                      arguments: order.orderNumber,
                    ),
                  ),
                if (order.status == OrderStatus.delivered)
                  CustomButton(
                    label: 'Return & Refund Details',
                    variant: CustomButtonVariant.outline,
                    onPressed: () => Get.toNamed<void>(
                      Routes.returnDetails,
                      arguments: order.orderNumber,
                    ),
                  ),
                if (order.refundDetails != null) ...[
                  const SizedBox(height: 10),
                  CustomButton(
                    label: 'View Refund Status',
                    variant: CustomButtonVariant.dark,
                    onPressed: () => Get.toNamed<void>(
                      Routes.refundStatus,
                      arguments: order.orderNumber,
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
      ),
    );
  }
}
