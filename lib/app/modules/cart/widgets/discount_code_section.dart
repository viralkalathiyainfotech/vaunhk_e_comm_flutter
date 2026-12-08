import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/cart_controller.dart';

/// Shared Figma `Discount entry` (`4208:45487` / `4207:102993`) used in Cart & Order Summary.
class DiscountCodeSection extends StatelessWidget {
  const DiscountCodeSection({super.key, required this.controller});

  final CartController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final applied = controller.appliedPromo.value;
      final err = controller.promoError.value;
      final hasInput = controller.hasPromoInput.value;

      final Color actionColor;
      if (applied != null) {
        actionColor = AppColors.stateError;
      } else if (hasInput) {
        actionColor = AppColors.brandPrimary;
      } else {
        actionColor = AppColors.textMuted;
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Discount code',
            style: AppTextStyles.paragraphSmall.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  height: 54,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.bgSurface,
                    borderRadius: AppRadius.input,
                    border: Border.all(
                      color: err.isNotEmpty
                          ? AppColors.stateError
                          : AppColors.borderSubtle,
                    ),
                  ),
                  child: TextField(
                    controller: controller.promoTextController,
                    readOnly: applied != null,
                    textCapitalization: TextCapitalization.characters,
                    textAlignVertical: TextAlignVertical.center,
                    style: AppTextStyles.uiButtonSm.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.028,
                      color: applied != null
                          ? AppColors.brandPrimary
                          : AppColors.textPrimary,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintText: 'ENTER CODE',
                      hintStyle: AppTextStyles.uiButtonSm.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.028,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 112,
                height: 54,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.bgSurface,
                    foregroundColor: actionColor,
                    surfaceTintColor: Colors.transparent,
                    side: const BorderSide(color: AppColors.borderSubtle),
                    shape: const RoundedRectangleBorder(
                      borderRadius: AppRadius.input,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  onPressed: applied != null
                      ? controller.removePromoCode
                      : controller.applyPromoCode,
                  child: Text(
                    applied != null ? 'REMOVE' : 'APPLY',
                    style: AppTextStyles.uiButtonSm.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.064,
                      color: actionColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (err.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              err,
              style: AppTextStyles.paragraphMicro.copyWith(
                color: AppColors.stateError,
              ),
            ),
          ],
          if (applied != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.brandSurface,
                borderRadius: AppRadius.chip,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      '${applied.code} · ${applied.description}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.paragraphMicroBold.copyWith(
                        color: AppColors.brandPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: controller.removePromoCode,
                    child: const CustomIcon(AppIcons.closeMuted, size: 14),
                  ),
                ],
              ),
            ),
          ],
        ],
      );
    });
  }
}
