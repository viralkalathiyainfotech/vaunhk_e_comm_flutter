import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/models/payment_method_model.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_bottom_sheet.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_card.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_states.dart';
import '../../cart/widgets/checkout_sheets.dart';
import '../controllers/payments_controller.dart';

/// Saved payment methods & Remove confirmation sheet (`3956:52416`, `3956:52509`).
class PaymentsView extends GetView<PaymentsController> {
  const PaymentsView({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Payment Methods',
        actions: [
          IconButton(
            onPressed: () =>
                CheckoutSheets.showAddCardSheet(controller.addCard),
            icon: const CustomIcon(AppIcons.plusBrand, size: 22),
          ),
        ],
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final items = controller.cards;
          if (items.isEmpty) {
            return CustomEmptyState(
              title: 'No Saved Payment Methods',
              description:
                  'Add a payment card for seamless one-tap VAUNHK Atelier checkout.',
              iconAsset: AppIcons.card,
              actionLabel: 'Add New Card',
              onAction: () =>
                  CheckoutSheets.showAddCardSheet(controller.addCard),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, idx) {
              final PaymentMethodModel card = items[idx];
              return CustomCard(
                borderColor: card.isDefault
                    ? AppColors.brandPrimary
                    : AppColors.borderSubtle,
                child: Row(
                  children: [
                    const CustomIcon(AppIcons.card, size: 28),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                card.maskedDisplay,
                                style: AppTextStyles.paragraphSmallBold
                                    .copyWith(color: onSurface),
                              ),
                              if (card.isDefault) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.brandSurface,
                                    borderRadius: AppRadius.badge,
                                  ),
                                  child: Text(
                                    'DEFAULT',
                                    style: AppTextStyles.paragraphMicro.copyWith(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.brandPrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Expires ${card.expiry} · ${card.holderName}',
                            style: AppTextStyles.paragraphMicro,
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () => _confirmRemoveCard(card),
                      child: Text(
                        'Remove',
                        style: AppTextStyles.paragraphMicroBold.copyWith(
                          color: AppColors.stateError,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomButton(
            label: 'Add New Card',
            leadingIconAsset: AppIcons.plusBrand,
            onPressed: () => CheckoutSheets.showAddCardSheet(controller.addCard),
          ),
        ),
      ),
    );
  }

  void _confirmRemoveCard(PaymentMethodModel card) {
    CustomBottomSheet.show<void>(
      title: 'Remove Payment Method?',
      subtitle: 'Are you sure you want to remove ${card.maskedDisplay}?',
      child: Column(
        children: [
          CustomButton(
            label: 'Yes, Remove Card',
            variant: CustomButtonVariant.danger,
            onPressed: () {
              Get.back<void>();
              controller.removeCard(card.id);
            },
          ),
          const SizedBox(height: 10),
          CustomButton(
            label: 'Cancel',
            variant: CustomButtonVariant.outline,
            onPressed: () => Get.back<void>(),
          ),
        ],
      ),
    );
  }
}
