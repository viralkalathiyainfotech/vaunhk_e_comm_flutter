import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_validators.dart';
import '../../../data/models/payment_method_model.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_bottom_sheet.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_controls.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/cart_controller.dart';

/// Shipping Address selection bottom sheet (`4207:103567`) & Add New Card sheet (`4481:46205`).
abstract final class CheckoutSheets {
  static void showShippingAddressSelector(CartController controller) {
    var pendingId = controller.selectedAddress.value?.id ??
        (controller.addresses.isNotEmpty ? controller.addresses.first.id : '');

    Get.bottomSheet<void>(
      StatefulBuilder(
        builder: (context, setState) {
          final maxH = MediaQuery.sizeOf(context).height * 0.85;
          return Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 640, maxHeight: maxH),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.bgSurface,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                ),
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                'Shipping Address',
                                style: AppTextStyles.displayH4.copyWith(
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () => Get.back<void>(),
                              borderRadius: BorderRadius.circular(18),
                              child: const Padding(
                                padding: EdgeInsets.all(4),
                                child: CustomIcon(
                                  AppIcons.closeX,
                                  size: 22,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Select a saved address or add a new one for this order.',
                          style: AppTextStyles.paragraphSmall.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Flexible(
                          child: SingleChildScrollView(
                            child: Obx(() {
                              final list = controller.addresses;
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ...list.map((addr) {
                                    final isSelected = pendingId == addr.id;
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: 16),
                                      decoration: BoxDecoration(
                                        color: AppColors.bgCanvas,
                                        borderRadius: AppRadius.productImage,
                                        border: isSelected
                                            ? Border.all(
                                                color: AppColors.brandPrimary,
                                              )
                                            : null,
                                      ),
                                      child: InkWell(
                                        borderRadius: AppRadius.productImage,
                                        onTap: () => setState(
                                          () => pendingId = addr.id,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(16),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Container(
                                                    width: 20,
                                                    height: 20,
                                                    padding:
                                                        const EdgeInsets.all(2),
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: AppColors
                                                            .brandPrimary,
                                                      ),
                                                    ),
                                                    child: isSelected
                                                        ? Container(
                                                            decoration:
                                                                const BoxDecoration(
                                                              color: AppColors
                                                                  .brandPrimary,
                                                              shape: BoxShape
                                                                  .circle,
                                                            ),
                                                          )
                                                        : null,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Expanded(
                                                    child: Text(
                                                      '${addr.recipientName} (${addr.label})',
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: AppTextStyles
                                                          .paragraphDefaultBold
                                                          .copyWith(
                                                        color: isSelected
                                                            ? AppColors
                                                                .textPrimary
                                                            : AppColors
                                                                .textSecondary,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 8),
                                                  InkWell(
                                                    onTap: () {
                                                      Get.back<void>();
                                                      Get.toNamed<void>(
                                                        Routes.addAddress,
                                                        arguments: {
                                                          'address': addr,
                                                          'fromCheckout': true,
                                                        },
                                                      );
                                                    },
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Text(
                                                          'EDIT',
                                                          style: AppTextStyles
                                                              .uiButtonLg
                                                              .copyWith(
                                                            fontSize: 15,
                                                            color: AppColors
                                                                .textPrimary,
                                                          ),
                                                        ),
                                                        const SizedBox(width: 4),
                                                        const CustomIcon(
                                                          AppIcons.editPen,
                                                          size: 18,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 12),
                                              Text(
                                                addr.streetLine1,
                                                style: AppTextStyles
                                                    .paragraphDefault
                                                    .copyWith(
                                                  color:
                                                      AppColors.textSecondary,
                                                ),
                                              ),
                                              Text(
                                                addr.postalCode,
                                                style: AppTextStyles
                                                    .paragraphDefault
                                                    .copyWith(
                                                  color:
                                                      AppColors.textSecondary,
                                                ),
                                              ),
                                              Text(
                                                '${addr.city}, ${addr.country}',
                                                style: AppTextStyles
                                                    .paragraphDefault
                                                    .copyWith(
                                                  color:
                                                      AppColors.textSecondary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                  InkWell(
                                    borderRadius: AppRadius.productImage,
                                    onTap: () {
                                      Get.back<void>();
                                      Get.toNamed<void>(
                                        Routes.addAddress,
                                        arguments: {'fromCheckout': true},
                                      );
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(16),
                                      decoration: const BoxDecoration(
                                        color: AppColors.bgCanvas,
                                        borderRadius: AppRadius.productImage,
                                      ),
                                      child: Row(
                                        children: [
                                          const CustomIcon(
                                            AppIcons.plusBrand,
                                            size: 20,
                                          ),
                                          const SizedBox(width: 8),
                                          Flexible(
                                            child: Text(
                                              'Add new shipping address',
                                              style: AppTextStyles
                                                  .paragraphDefaultBold
                                                  .copyWith(
                                                color: AppColors.brandPrimary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                        ),
                        const SizedBox(height: 22),
                        CustomButton(
                          label: 'SAVE CHANGES',
                          variant: CustomButtonVariant.primary,
                          onPressed: () {
                            final match = controller.addresses.firstWhereOrNull(
                              (a) => a.id == pendingId,
                            );
                            if (match != null) {
                              controller.selectAddress(match);
                            }
                            Get.back<void>();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.overlayScrim,
    );
  }

  static void showAddCardSheet(
    void Function(PaymentMethodModel card) onSaveCard,
  ) {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: 'ALEXANDRA MORGAN');
    final numberCtrl = TextEditingController();
    final expiryCtrl = TextEditingController();
    final cvvCtrl = TextEditingController();
    var makeDefault = true;

    CustomBottomSheet.show<void>(
      title: 'Add New Card',
      subtitle: 'Encrypted tokenization via VAUNHK Payments',
      child: StatefulBuilder(
        builder: (context, setState) {
          return Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextField(
                  label: 'CARDHOLDER NAME',
                  hintText: 'Full name as printed on card',
                  controller: nameCtrl,
                  validator: (v) =>
                      AppValidators.requiredField(v, label: 'Cardholder name'),
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  label: 'CARD NUMBER',
                  hintText: '4532 •••• •••• 1904',
                  controller: numberCtrl,
                  keyboardType: TextInputType.number,
                  validator: AppValidators.cardNumber,
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'EXPIRY (MM/YY)',
                        hintText: '09/29',
                        controller: expiryCtrl,
                        validator: AppValidators.expiryDate,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomTextField(
                        label: 'CVV',
                        hintText: '842',
                        controller: cvvCtrl,
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        validator: AppValidators.cvv,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                CustomCheckbox(
                  value: makeDefault,
                  label: 'Set as default payment method',
                  onChanged: (val) => setState(() => makeDefault = val),
                ),
                const SizedBox(height: 18),
                CustomButton(
                  label: 'Save Payment Card',
                  onPressed: () {
                    if (!(formKey.currentState?.validate() ?? false)) return;
                    final digits =
                        numberCtrl.text.replaceAll(RegExp(r'[^\d]'), '');
                    final last4 = digits.length >= 4
                        ? digits.substring(digits.length - 4)
                        : digits.padLeft(4, '0');
                    final brand = digits.startsWith('5')
                        ? CardBrand.mastercard
                        : (digits.startsWith('3')
                            ? CardBrand.amex
                            : CardBrand.visa);
                    onSaveCard(
                      PaymentMethodModel(
                        id: 'pm-${DateTime.now().millisecondsSinceEpoch}',
                        brand: brand,
                        holderName: nameCtrl.text.trim().toUpperCase(),
                        last4: last4,
                        expiry: expiryCtrl.text.trim(),
                        isDefault: makeDefault,
                      ),
                    );
                    Get.back<void>();
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
