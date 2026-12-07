import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/order_model.dart';
import '../../../data/static_data/orders_static_data.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_bottom_sheet.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_controls.dart';
import '../../../shared/widgets/custom_image.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/orders_controller.dart';

/// Select Cancellation + Cancellation Reason Sheet + Other textarea (`steps/139-141`).
class SelectCancellationView extends GetView<OrdersController> {
  const SelectCancellationView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderNumber = (Get.arguments as String?) ?? '#VH-10428';
    final order = controller.getByOrderNumber(orderNumber);

    return Scaffold(
      appBar: const CustomAppBar(title: 'Select Cancellation'),
      body: ResponsiveContainer(
        child: Obx(() {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Select garments from ${order.orderNumber} to cancel:',
                    style: AppTextStyles.paragraphSmallMedium,
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: order.items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, idx) {
                    final item = order.items[idx];
                    final selected =
                        controller.selectedItemIndices.contains(idx);
                    return InkWell(
                      onTap: () => controller.toggleCancelItem(idx),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: AppRadius.card,
                          border: Border.all(
                            color: selected
                                ? AppColors.brandPrimary
                                : AppColors.borderSubtle,
                          ),
                        ),
                        child: Row(
                          children: [
                            CustomCheckbox(
                              value: selected,
                              onChanged: (_) => controller.toggleCancelItem(idx),
                            ),
                            const SizedBox(width: 8),
                            CustomImage(
                              item.imageAsset,
                              width: 64,
                              height: 82,
                              borderRadius: AppRadius.card,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.paragraphSmallBold,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Size: ${item.size} · ${item.color}',
                                    style: AppTextStyles.paragraphMicro,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    CurrencyFormatter.formatCad(item.priceCad),
                                    style: AppTextStyles.paragraphSmallBold
                                        .copyWith(color: AppColors.brandPrimary),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: CustomButton(
                    label: 'Proceed to Reason',
                    onPressed: controller.selectedItemIndices.isEmpty
                        ? null
                        : () => _showCancellationReasonSheet(order),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  void _showCancellationReasonSheet(OrderModel order) {
    CustomBottomSheet.show<void>(
      title: 'Cancellation Reason',
      subtitle: 'Select why you are cancelling this allocation',
      bottomAction: CustomButton(
        label: 'Confirm Cancellation',
        variant: CustomButtonVariant.danger,
        onPressed: () {
          Get.back<void>();
          controller.submitCancellation(order);
        },
      ),
      child: Obx(() {
        final current = controller.selectedReason.value;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...OrdersStaticData.cancellationReasons.map(
              (reason) => CustomRadioButton<String>(
                value: reason,
                groupValue: current,
                label: reason,
                onChanged: (v) => controller.selectedReason.value = v,
              ),
            ),
            if (current == 'Other') ...[
              const SizedBox(height: 12),
              CustomTextField(
                label: 'ADDITIONAL DETAILS',
                hintText: 'Describe reason for cancellation...',
                controller: controller.otherReasonCtrl,
                maxLines: 4,
                maxLength: 500,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${controller.otherCharCount.value} / 500 characters',
                  style: AppTextStyles.paragraphMicro,
                ),
              ),
            ],
          ],
        );
      }),
    );
  }
}
