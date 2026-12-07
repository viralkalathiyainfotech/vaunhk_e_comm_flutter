import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/models/address_model.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_bottom_sheet.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_card.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_states.dart';
import '../controllers/addresses_controller.dart';

/// Addresses list, Empty state, & Remove confirmation sheet (`3956:50897`, `4207:106034`).
class AddressesView extends GetView<AddressesController> {
  const AddressesView({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Addresses',
        actions: [
          IconButton(
            onPressed: () => Get.toNamed<void>(Routes.addAddress),
            icon: const CustomIcon(AppIcons.plusBrand, size: 22),
          ),
        ],
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final items = controller.addresses;
          if (items.isEmpty) {
            return CustomEmptyState(
              title: 'No Saved Addresses',
              description:
                  'Add a residence or studio delivery address for faster DDP checkout.',
              actionLabel: 'Add Shipping Address',
              onAction: () => Get.toNamed<void>(Routes.addAddress),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, idx) {
              final AddressModel addr = items[idx];
              return CustomCard(
                borderColor: addr.isDefault
                    ? AppColors.brandPrimary
                    : AppColors.borderSubtle,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  addr.recipientName,
                                  style: AppTextStyles.paragraphDefaultBold
                                      .copyWith(color: onSurface),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: addr.isDefault
                                      ? AppColors.brandSurface
                                      : AppColors.bgElevated,
                                  borderRadius: AppRadius.badge,
                                ),
                                child: Text(
                                  addr.isDefault ? 'DEFAULT' : addr.label.toUpperCase(),
                                  style: AppTextStyles.paragraphMicro.copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: addr.isDefault
                                        ? AppColors.brandPrimary
                                        : AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: () => _showAddressActions(addr),
                          icon: const CustomIcon(AppIcons.moreMenu, size: 20),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      addr.singleLineAddress,
                      style: AppTextStyles.paragraphSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      addr.phoneNumber,
                      style: AppTextStyles.paragraphMicro,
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
            label: 'Add New Address',
            leadingIconAsset: AppIcons.plusBrand,
            onPressed: () => Get.toNamed<void>(Routes.addAddress),
          ),
        ),
      ),
    );
  }

  void _showAddressActions(AddressModel addr) {
    CustomBottomSheet.show<void>(
      title: addr.label,
      subtitle: addr.recipientName,
      child: Column(
        children: [
          if (!addr.isDefault)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CustomButton(
                label: 'Set as Default Address',
                variant: CustomButtonVariant.outline,
                onPressed: () {
                  controller.setDefaultAddress(addr.id);
                  Get.back<void>();
                },
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: CustomButton(
              label: 'Edit Address',
              variant: CustomButtonVariant.outline,
              onPressed: () {
                Get.back<void>();
                Get.toNamed<void>(
                  Routes.addAddress,
                  arguments: {'address': addr},
                );
              },
            ),
          ),
          CustomButton(
            label: 'Remove Address',
            variant: CustomButtonVariant.danger,
            onPressed: () {
              Get.back<void>();
              _confirmRemoveAddress(addr);
            },
          ),
        ],
      ),
    );
  }

  void _confirmRemoveAddress(AddressModel addr) {
    CustomBottomSheet.show<void>(
      title: 'Remove Address?',
      subtitle: 'Are you sure you want to remove "${addr.streetLine1}"?',
      child: Column(
        children: [
          CustomButton(
            label: 'Yes, Remove Address',
            variant: CustomButtonVariant.danger,
            onPressed: () {
              Get.back<void>();
              controller.removeAddress(addr.id);
            },
          ),
          const SizedBox(height: 10),
          CustomButton(
            label: 'Keep Address',
            variant: CustomButtonVariant.outline,
            onPressed: () => Get.back<void>(),
          ),
        ],
      ),
    );
  }
}
