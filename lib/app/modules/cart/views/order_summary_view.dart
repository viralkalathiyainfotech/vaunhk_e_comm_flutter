import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_image.dart';
import '../controllers/cart_controller.dart';
import '../widgets/checkout_sheets.dart';
import '../widgets/discount_code_section.dart';

/// Order Summary screen matching Figma `4207:102984` (`steps/106/media_0.png`) pixel-for-pixel.
class OrderSummaryView extends GetView<CartController> {
  const OrderSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(title: 'Order summary'),
      body: ResponsiveContainer(
        child: Obx(() {
          final addr = controller.selectedAddress.value;
          final items = controller.items;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                  children: [
                    Expanded(
                      child: Text(
                        addr != null
                            ? '${addr.recipientName} (${addr.label})'
                            : 'Select Delivery Address',
                        style: AppTextStyles.paragraphDefaultBold
                            .copyWith(color: onSurface),
                      ),
                    ),
                    InkWell(
                      onTap: () =>
                          CheckoutSheets.showShippingAddressSelector(controller),
                      child: Row(
                        children: [
                          Text(
                            'CHANGE',
                            style: AppTextStyles.paragraphSmallBold
                                .copyWith(color: onSurface),
                          ),
                          const SizedBox(width: 4),
                          const CustomIcon(AppIcons.chevronDown, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
                if (addr != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    addr.streetLine1,
                    style: AppTextStyles.paragraphSmall,
                  ),
                  Text(
                    addr.postalCode,
                    style: AppTextStyles.paragraphSmall,
                  ),
                  Text(
                    '${addr.city}, ${addr.country}',
                    style: AppTextStyles.paragraphSmall,
                  ),
                ],
                const SizedBox(height: 16),
                const Divider(height: 1),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (context, idx) {
                    final item = items[idx];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Row(
                        children: [
                          Container(
                            width: 72,
                            height: 88,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE9EBEE),
                              borderRadius: AppRadius.card,
                            ),
                            child: CustomImage(
                              item.product.primaryImage,
                              width: 72,
                              height: 88,
                              borderRadius: AppRadius.card,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.product.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.paragraphSmallBold
                                      .copyWith(color: onSurface),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Qty ${item.quantity}',
                                  style: AppTextStyles.paragraphMicro,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  CurrencyFormatter.formatCad(item.lineTotal),
                                  style: AppTextStyles.paragraphSmallBold
                                      .copyWith(color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.bgCanvas,
                    border: Border(
                      top: BorderSide(color: AppColors.borderSubtle),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                const SizedBox(height: 16),
                DiscountCodeSection(controller: controller),
                const SizedBox(height: 18),
                const Divider(height: 1),
                const SizedBox(height: 16),
                _row(
                  'Subtotal',
                  CurrencyFormatter.formatCad(controller.subtotalCad),
                  isBold: true,
                ),
                const SizedBox(height: 8),
                _row('Shipping', 'FREE', valueColor: AppColors.textSecondary),
                const SizedBox(height: 8),
                _row(
                  'Duties & taxes (13%)',
                  CurrencyFormatter.formatCad(controller.taxCad),
                  valueColor: AppColors.textSecondary,
                ),
                if (controller.discountCad > 0) ...[
                  const SizedBox(height: 8),
                  _row(
                    'Discount applied',
                    '- ${CurrencyFormatter.formatCad(controller.discountCad)}',
                    valueColor: AppColors.stateSuccess,
                  ),
                ],
                const SizedBox(height: 16),
                const Divider(height: 1),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        'Total',
                        style: AppTextStyles.paragraphDefaultBold
                            .copyWith(color: onSurface),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        CurrencyFormatter.formatCad(controller.totalCad),
                        textAlign: TextAlign.end,
                        style: AppTextStyles.paragraphDefaultBold
                            .copyWith(color: onSurface),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                CustomButton(
                  label: 'CONTINUE TO PAYMENT',
                  onPressed: () => Get.toNamed<void>(Routes.checkout),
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
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _row(
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            style: isBold
                ? AppTextStyles.paragraphDefaultBold
                : AppTextStyles.paragraphSmall,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: (isBold
                    ? AppTextStyles.paragraphDefaultBold
                    : AppTextStyles.paragraphSmallMedium)
                .copyWith(color: valueColor ?? AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}
