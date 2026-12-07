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
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/cart_controller.dart';

/// Shipping Address selection bottom sheet (`4207:103386`) & Add New Card sheet (`4481:46205`).
abstract final class CheckoutSheets {
  static void showShippingAddressSelector(CartController controller) {
    CustomBottomSheet.show<void>(
      title: 'Shipping Address',
      subtitle: 'Select delivery destination or register a new address',
      bottomAction: CustomButton(
        label: 'ADD NEW SHIPPING ADDRESS',
        variant: CustomButtonVariant.outline,
        leadingIconAsset: AppIcons.plusBrand,
        onPressed: () {
          Get.back<void>();
          Get.toNamed<void>(Routes.addAddress, arguments: {'fromCheckout': true});
        },
      ),
      child: Obx(() {
        final list = controller.addresses;
        final current = controller.selectedAddress.value;
        return Column(
          children: list.map((addr) {
            final isSelected = current?.id == addr.id;
            return InkWell(
              onTap: () {
                controller.selectAddress(addr);
                Get.back<void>();
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.brandSurface
                      : Theme.of(Get.context!).colorScheme.surface,
                  borderRadius: AppRadius.card,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.brandPrimary
                        : AppColors.borderSubtle,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomRadioButton<String>(
                      value: addr.id,
                      groupValue: current?.id,
                      onChanged: (_) {
                        controller.selectAddress(addr);
                        Get.back<void>();
                      },
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                addr.recipientName,
                                style: AppTextStyles.paragraphSmallBold,
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                color: AppColors.bgElevated,
                                child: Text(
                                  addr.label.toUpperCase(),
                                  style: AppTextStyles.paragraphMicro.copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            addr.singleLineAddress,
                            style: AppTextStyles.paragraphMicro,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            addr.phoneNumber,
                            style: AppTextStyles.paragraphMicro,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      }),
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
