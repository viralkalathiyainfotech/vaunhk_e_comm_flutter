import 'package:flutter/gestures.dart';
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

/// Checkout payment screen matching Figma `4439:45582` (`steps/109/media_0.png`) pixel-for-pixel.
class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  @override
  void initState() {
    super.initState();
    _termsRecognizer = TapGestureRecognizer()
      ..onTap = () => Get.toNamed<void>(Routes.legal);
    _privacyRecognizer = TapGestureRecognizer()
      ..onTap = () => Get.toNamed<void>(Routes.legal);
  }

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CartController>();

    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(
        title: 'Checkout',
        backgroundColor: AppColors.bgCanvas,
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final addr = controller.selectedAddress.value;
          final items = controller.items;
          final applied = controller.appliedPromo.value;
          final methods = controller.paymentMethods;
          final currentPm = controller.selectedPaymentMethod.value;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (addr != null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: AppColors.bgCanvas,
                      border: Border(
                        bottom: BorderSide(color: AppColors.borderSubtle),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Delivery Address',
                          style: AppTextStyles.paragraphDefaultBold.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '${addr.recipientName} (${addr.label})',
                          style: AppTextStyles.paragraphDefault.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          addr.streetLine1,
                          style: AppTextStyles.paragraphDefault.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          addr.postalCode,
                          style: AppTextStyles.paragraphDefault.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          '${addr.city}, ${addr.country}',
                          style: AppTextStyles.paragraphDefault.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (items.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: List.generate(items.length, (idx) {
                        final item = items[idx];
                        final isLast = idx == items.length - 1;
                        return Container(
                          padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
                          margin: EdgeInsets.only(bottom: isLast ? 0 : 16),
                          decoration: BoxDecoration(
                            border: isLast
                                ? null
                                : const Border(
                                    bottom: BorderSide(
                                      color: AppColors.borderSubtle,
                                    ),
                                  ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 72,
                                height: 92,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFE9EBEE),
                                  borderRadius: AppRadius.card,
                                ),
                                child: CustomImage(
                                  item.product.primaryImage,
                                  width: 72,
                                  height: 92,
                                  borderRadius: AppRadius.card,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    minHeight: 92,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.product.title,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: AppTextStyles
                                                .paragraphDefault
                                                .copyWith(
                                              height: 22 / 16,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            'Qty ${item.quantity}',
                                            style: AppTextStyles.paragraphSmall
                                                .copyWith(
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        CurrencyFormatter.formatCad(
                                          item.lineTotal,
                                        ),
                                        style: AppTextStyles
                                            .paragraphSmallBold
                                            .copyWith(
                                          color: AppColors.textSecondary,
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
                    ),
                  ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
                  decoration: const BoxDecoration(
                    color: AppColors.bgCanvas,
                    border: Border.symmetric(
                      horizontal: BorderSide(color: AppColors.borderSubtle),
                    ),
                  ),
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
                              style: AppTextStyles.displayH4.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${controller.totalItemCount} ITEM',
                            style: AppTextStyles.paragraphSmallBold.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      if (applied != null) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          decoration: const BoxDecoration(
                            border: Border.symmetric(
                              horizontal: BorderSide(
                                color: AppColors.borderSubtle,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  'Discount code applied',
                                  style: AppTextStyles.paragraphDefault
                                      .copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                applied.code,
                                style: AppTextStyles.paragraphDefaultBold
                                    .copyWith(color: AppColors.brandPrimary),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      _costRow(
                        'Subtotal',
                        CurrencyFormatter.formatCad(controller.subtotalCad),
                        isBold: true,
                      ),
                      const SizedBox(height: 10),
                      _costRow(
                        'Shipping',
                        'FREE',
                        valueColor: AppColors.textSecondary,
                      ),
                      const SizedBox(height: 10),
                      _costRow(
                        'Duties & taxes (13%)',
                        CurrencyFormatter.formatCad(controller.taxCad),
                        valueColor: AppColors.textSecondary,
                      ),
                      if (controller.discountCad > 0) ...[
                        const SizedBox(height: 10),
                        _costRow(
                          'Discount applied',
                          '- ${CurrencyFormatter.formatCad(controller.discountCad)}',
                          valueColor: AppColors.stateSuccess,
                        ),
                      ],
                      const SizedBox(height: 14),
                      const Divider(height: 1),
                      const SizedBox(height: 14),
                      _costRow(
                        'Total',
                        CurrencyFormatter.formatCad(controller.totalCad),
                        isBold: true,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Payment Method',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.displayH4.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${methods.length} CARDS',
                            style: AppTextStyles.paragraphSmallBold.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      ...List.generate(methods.length, (idx) {
                        final pm = methods[idx];
                        final isSelected = currentPm?.id == pm.id;
                        final isLast = idx == methods.length - 1;
                        return InkWell(
                          onTap: () => controller.selectPaymentMethod(pm),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            decoration: BoxDecoration(
                              border: isLast
                                  ? null
                                  : const Border(
                                      bottom: BorderSide(
                                        color: AppColors.borderSubtle,
                                      ),
                                    ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.brandPrimary,
                                    ),
                                  ),
                                  child: isSelected
                                      ? Container(
                                          decoration: const BoxDecoration(
                                            color: AppColors.brandPrimary,
                                            shape: BoxShape.circle,
                                          ),
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 14),
                                const CustomIcon(AppIcons.card, size: 28),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              '${pm.brandLabel} ending ${pm.last4}',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppTextStyles
                                                  .paragraphDefault
                                                  .copyWith(
                                                color: AppColors.textPrimary,
                                              ),
                                            ),
                                          ),
                                          if (pm.isDefault) ...[
                                            Container(
                                              width: 1,
                                              height: 16,
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 8,
                                              ),
                                              color: AppColors.borderMedium,
                                            ),
                                            Text(
                                              '(Default)',
                                              style: AppTextStyles
                                                  .paragraphDefault
                                                  .copyWith(
                                                color: AppColors.textSecondary,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Expires ${pm.expiry}',
                                        style: AppTextStyles.paragraphSmall
                                            .copyWith(
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 6),
                      InkWell(
                        borderRadius: AppRadius.productImage,
                        onTap: () => CheckoutSheets.showAddCardSheet(
                          controller.addNewPaymentMethod,
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: const BoxDecoration(
                            color: AppColors.bgCanvas,
                            borderRadius: AppRadius.productImage,
                          ),
                          child: Row(
                            children: [
                              const CustomIcon(AppIcons.plusBrand, size: 20),
                              const SizedBox(width: 8),
                              Text(
                                'Add Card',
                                style: AppTextStyles.paragraphDefaultBold
                                    .copyWith(color: AppColors.brandPrimary),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 22,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.bgCanvas,
                    border: Border.symmetric(
                      horizontal: BorderSide(color: AppColors.borderSubtle),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ready to place your order?',
                        style: AppTextStyles.displayH4.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      RichText(
                        text: TextSpan(
                          style: AppTextStyles.paragraphDefault.copyWith(
                            color: AppColors.textSecondary,
                          ),
                          children: [
                            const TextSpan(
                              text: 'By placing your order, you agree to our ',
                            ),
                            TextSpan(
                              text: 'Terms of Conditions',
                              recognizer: _termsRecognizer,
                              style: AppTextStyles.paragraphDefault.copyWith(
                                color: AppColors.textPrimary,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.textPrimary,
                              ),
                            ),
                            const TextSpan(text: ' and acknowledge our '),
                            TextSpan(
                              text: 'Privacy Policy',
                              recognizer: _privacyRecognizer,
                              style: AppTextStyles.paragraphDefault.copyWith(
                                color: AppColors.textPrimary,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.textPrimary,
                              ),
                            ),
                            const TextSpan(text: '.'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Your order total is ${CurrencyFormatter.formatCad(controller.totalCad)}.',
                        style: AppTextStyles.paragraphNav.copyWith(
                          color: AppColors.brandPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                    child: Column(
                      children: [
                        CustomButton(
                          label:
                              'PLACE ORDER · ${CurrencyFormatter.formatCad(controller.totalCad)}',
                          onPressed: controller.placeOrder,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CustomIcon(AppIcons.securityShield, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              'Secure checkout',
                              style: AppTextStyles.paragraphSmall.copyWith(
                                color: AppColors.stateSuccess,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Review your final total before payment.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.paragraphSmall.copyWith(
                            color: AppColors.textSecondary,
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
      ),
    );
  }

  Widget _costRow(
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
                ? AppTextStyles.paragraphDefaultBold.copyWith(
                    color: AppColors.textPrimary,
                  )
                : AppTextStyles.paragraphSmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: (isBold
                    ? AppTextStyles.paragraphDefaultBold
                    : AppTextStyles.paragraphSmallBold)
                .copyWith(color: valueColor ?? AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}
