import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_icons.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_text_styles.dart';
import 'custom_icon.dart';

/// Custom Checkbox matching Figma Filter Sidebar & Checkout acknowledgment styling.
class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.trailing,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              width: AppDimensions.checkboxSize,
              height: AppDimensions.checkboxSize,
              decoration: BoxDecoration(
                color: value ? AppColors.brandPrimary : Colors.transparent,
                borderRadius: AppRadius.badge,
                border: Border.all(
                  color: value ? AppColors.brandPrimary : AppColors.borderMedium,
                  width: 1.4,
                ),
              ),
              alignment: Alignment.center,
              child: value
                  ? const CustomIcon(
                      AppIcons.checkWhite,
                      size: 11,
                      color: AppColors.textOnBrand,
                    )
                  : null,
            ),
            if (label != null) ...[
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label!,
                  style: AppTextStyles.paragraphSmall.copyWith(color: onSurface),
                ),
              ),
            ],
            ?trailing,
          ],
        ),
      ),
    );
  }
}

/// Custom Radio Button matching Figma Sort By, Address Selection, and Cancellation sheets.
class CustomRadioButton<T> extends StatelessWidget {
  const CustomRadioButton({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.label,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T> onChanged;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final selected = value == groupValue;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return InkWell(
      onTap: () => onChanged(value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              width: AppDimensions.radioSize,
              height: AppDimensions.radioSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected
                      ? AppColors.brandPrimary
                      : AppColors.borderMedium,
                  width: selected ? 5 : 1.5,
                ),
              ),
            ),
            if (label != null) ...[
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label!,
                  style: AppTextStyles.paragraphSmallMedium.copyWith(
                    color: onSurface,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Custom Toggle Switch matching Figma `Settings ~ Main` (`Toggles`).
class CustomSwitch extends StatelessWidget {
  const CustomSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: AppDimensions.switchWidth,
        height: AppDimensions.switchHeight,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: value ? AppColors.brandPrimary : AppColors.borderMedium,
          borderRadius: AppRadius.full,
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 180),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              color: AppColors.bgSurface,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
