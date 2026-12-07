import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_controls.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/cart_controller.dart';
import '../widgets/checkout_sheets.dart';

/// Checkout payment screen matching Figma `4439:45582` (`steps/109/media_0.png`) pixel-for-pixel.
class CheckoutView extends GetView<CartController> {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(title: 'Checkout'),
      body: ResponsiveContainer(
        child: Obx(() {
          final addr = controller.selectedAddress.value;
          final methods = controller.paymentMethods;
          final currentPm = controller.selectedPaymentMethod.value;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (addr != null) ...[
                  Text(
                    'Delivery Address',
                    style: AppTextStyles.paragraphDefaultBold
                        .copyWith(color: onSurface),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${addr.recipientName} (${addr.label})',
                    style: AppTextStyles.paragraphSmall,
                  ),
                  Text(addr.streetLine1, style: AppTextStyles.paragraphSmall),
                  Text(addr.postalCode, style: AppTextStyles.paragraphSmall),
                  Text(
                    '${addr.city}, ${addr.country}',
                    style: AppTextStyles.paragraphSmall,
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1),
                  const SizedBox(height: 16),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Order summary',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.displayH4.copyWith(color: onSurface),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${controller.totalItemCount} ITEM',
                      style: AppTextStyles.paragraphSmall,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                if (controller.appliedPromo.value != null) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Discount code applied',
                        style: AppTextStyles.paragraphSmall,
                      ),
                      Text(
                        controller.appliedPromo.value!.code,
                        style: AppTextStyles.paragraphSmallBold.copyWith(
                          color: AppColors.brandPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Subtotal', style: AppTextStyles.paragraphDefaultBold),
                    Text(
                      CurrencyFormatter.formatCad(controller.subtotalCad),
                      style: AppTextStyles.paragraphDefaultBold,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Shipping', style: AppTextStyles.paragraphSmall),
                    Text('FREE', style: AppTextStyles.paragraphSmall),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Duties & taxes (13%)',
                      style: AppTextStyles.paragraphSmall,
                    ),
                    Text(
                      CurrencyFormatter.formatCad(controller.taxCad),
                      style: AppTextStyles.paragraphSmall,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total', style: AppTextStyles.paragraphDefaultBold),
                    Text(
                      CurrencyFormatter.formatCad(controller.totalCad),
                      style: AppTextStyles.paragraphDefaultBold,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Payment Method',
                      style: AppTextStyles.displayH4.copyWith(color: onSurface),
                    ),
                    Text(
                      '${methods.length} SAVED',
                      style: AppTextStyles.paragraphMicro,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...methods.map((pm) {
                  return InkWell(
                    onTap: () => controller.selectPaymentMethod(pm),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: AppColors.borderSubtle),
                        ),
                      ),
                      child: Row(
                        children: [
                          CustomRadioButton<String>(
                            value: pm.id,
                            groupValue: currentPm?.id,
                            onChanged: (_) => controller.selectPaymentMethod(pm),
                          ),
                          const SizedBox(width: 10),
                          const CustomIcon(AppIcons.card, size: 26),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${pm.brandLabel} ending ${pm.last4}${pm.isDefault ? ' | (Default)' : ''}',
                                  style: AppTextStyles.paragraphSmallMedium
                                      .copyWith(color: onSurface),
                                ),
                                Text(
                                  'Expires ${pm.expiry}',
                                  style: AppTextStyles.paragraphMicro,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () => CheckoutSheets.showAddCardSheet(
                    controller.addNewPaymentMethod,
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.bgCanvas,
                      borderRadius: AppRadius.chip,
                    ),
                    child: Row(
                      children: [
                        const CustomIcon(
                          AppIcons.plusMuted,
                          size: 18,
                          color: AppColors.brandPrimary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Add Card',
                          style: AppTextStyles.paragraphSmallBold.copyWith(
                            color: AppColors.brandPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Ready to place your order?',
                  style: AppTextStyles.displayH4.copyWith(color: onSurface),
                ),
                const SizedBox(height: 8),
                Text(
                  'By placing your order, you agree to our Terms of Conditions and acknowledge our Privacy Policy.',
                  style: AppTextStyles.paragraphSmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Your order total is ${CurrencyFormatter.formatCad(controller.totalCad)}.',
                  style: AppTextStyles.paragraphDefault.copyWith(
                    color: AppColors.brandPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                CustomButton(
                  label:
                      'PLACE ORDER · ${CurrencyFormatter.formatCad(controller.totalCad)}',
                  onPressed: controller.placeOrder,
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CustomIcon(AppIcons.securityShield, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      'Secure checkout',
                      style: AppTextStyles.paragraphSmall.copyWith(
                        color: AppColors.stateSuccess,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Center(
                  child: Text(
                    'Review your final total before payment.',
                    style: AppTextStyles.paragraphMicro.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
