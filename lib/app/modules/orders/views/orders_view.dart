import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/order_model.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/status_badge.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_bottom_sheet.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_card.dart';
import '../../../shared/widgets/custom_controls.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_image.dart';
import '../../../shared/widgets/custom_states.dart';
import '../controllers/orders_controller.dart';

/// Orders listing screen matching Figma `3847:42608` (`steps/130/media_0.png`) pixel-for-pixel.
class OrdersView extends GetView<OrdersController> {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: CustomAppBar(
        title: 'Orders',
        actions: [
          InkWell(
            onTap: _showManageOrdersSheet,
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: CustomIcon(
                AppIcons.filterSliders,
                width: 16,
                height: 14,
                color: onSurface,
              ),
            ),
          ),
        ],
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final orders = controller.filteredOrders;
          if (orders.isEmpty) {
            return CustomEmptyState(
              title: 'No Orders Found',
              description:
                  'There are currently no orders matching the selected status filter.',
              actionLabel: 'View All Orders',
              onAction: controller.clearFilters,
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            separatorBuilder: (_, _) => const SizedBox(height: 14),
            itemBuilder: (context, idx) {
              final order = orders[idx];
              final firstItem = order.items.first;
              final actionLabel = switch (order.status) {
                OrderStatus.pending || OrderStatus.delivered => 'VIEW DETAILS',
                OrderStatus.inTransit => 'TRACK ORDER',
                OrderStatus.cancelled => 'VIEW REFUND',
              };

              return CustomCard(
                backgroundColor: AppColors.bgCanvas,
                padding: const EdgeInsets.all(18),
                onTap: () => Get.toNamed<void>(
                  Routes.orderDetail,
                  arguments: order.orderNumber,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.orderNumber,
                                style: AppTextStyles.paragraphDefaultBold
                                    .copyWith(color: onSurface),
                              ),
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
                    const SizedBox(height: 12),
                    const Divider(height: 1),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: AppColors.borderSubtle),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 84,
                            height: 98,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE9EBEE),
                              borderRadius: AppRadius.card,
                            ),
                            child: CustomImage(
                              firstItem.imageAsset,
                              width: 84,
                              height: 98,
                              borderRadius: AppRadius.card,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  firstItem.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.paragraphSmallMedium
                                      .copyWith(color: onSurface),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'SIZE: ${firstItem.size}  COLOR: ${firstItem.color.toUpperCase()}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.paragraphMicro,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'PRICE: ${CurrencyFormatter.formatCad(firstItem.priceCad)}',
                                  style: AppTextStyles.paragraphSmallBold
                                      .copyWith(color: onSurface),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${order.totalItemCount} ${order.totalItemCount == 1 ? 'item' : 'items'}',
                          style: AppTextStyles.paragraphSmall,
                        ),
                        Text(
                          CurrencyFormatter.formatCad(order.totalCad),
                          style: AppTextStyles.paragraphSmallBold
                              .copyWith(color: onSurface),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    CustomButton(
                      label: actionLabel,
                      size: CustomButtonSize.md,
                      variant: CustomButtonVariant.outline,
                      onPressed: () {
                        if (order.status == OrderStatus.inTransit) {
                          Get.toNamed<void>(
                            Routes.trackOrder,
                            arguments: order,
                          );
                        } else if (order.status == OrderStatus.cancelled) {
                          Get.toNamed<void>(
                            Routes.refundStatus,
                            arguments: order.orderNumber,
                          );
                        } else {
                          Get.toNamed<void>(
                            Routes.orderDetail,
                            arguments: order.orderNumber,
                          );
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          );
        }),
      ),
    );
  }

  void _showManageOrdersSheet() {
    CustomBottomSheet.show<void>(
      title: 'Manage Orders',
      subtitle: 'Filter by dispatch stage or time period',
      bottomAction: Row(
        children: [
          Expanded(
            child: CustomButton(
              label: 'Clear',
              variant: CustomButtonVariant.outline,
              onPressed: () {
                controller.clearFilters();
                Get.back<void>();
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: CustomButton(
              label: 'Apply Filter',
              onPressed: () => Get.back<void>(),
            ),
          ),
        ],
      ),
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ORDER STATUS',
              style: AppTextStyles.paragraphMicroBold.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 6),
            CustomRadioButton<OrderStatus?>(
              value: null,
              groupValue: controller.statusFilter.value,
              label: 'All Orders',
              onChanged: controller.setStatusFilter,
            ),
            CustomRadioButton<OrderStatus?>(
              value: OrderStatus.inTransit,
              groupValue: controller.statusFilter.value,
              label: 'On the way / In Transit',
              onChanged: controller.setStatusFilter,
            ),
            CustomRadioButton<OrderStatus?>(
              value: OrderStatus.delivered,
              groupValue: controller.statusFilter.value,
              label: 'Delivered',
              onChanged: controller.setStatusFilter,
            ),
            CustomRadioButton<OrderStatus?>(
              value: OrderStatus.pending,
              groupValue: controller.statusFilter.value,
              label: 'Pending Atelier Inspection',
              onChanged: controller.setStatusFilter,
            ),
            CustomRadioButton<OrderStatus?>(
              value: OrderStatus.cancelled,
              groupValue: controller.statusFilter.value,
              label: 'Cancelled',
              onChanged: controller.setStatusFilter,
            ),
            const SizedBox(height: 14),
            Text(
              'TIME PERIOD',
              style: AppTextStyles.paragraphMicroBold.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 6),
            ...OrdersController.timeRanges.map(
              (tr) => CustomRadioButton<String>(
                value: tr,
                groupValue: controller.timeRangeFilter.value,
                label: tr,
                onChanged: (v) => controller.timeRangeFilter.value = v,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
