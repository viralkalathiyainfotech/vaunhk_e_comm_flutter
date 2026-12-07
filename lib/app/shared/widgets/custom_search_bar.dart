import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_icons.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_text_styles.dart';
import 'custom_icon.dart';

/// Reusable VAUNHK Search bar matching Figma `Search ~ Default` header input.
class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
    required this.controller,
    this.hintText = 'Search VAUNHK archive, garments, textiles...',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return SizedBox(
      height: AppDimensions.searchBarHeight,
      child: TextField(
        controller: controller,
        autofocus: autofocus,
        textInputAction: TextInputAction.search,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        style: AppTextStyles.paragraphSmallMedium.copyWith(color: onSurface),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTextStyles.paragraphSmall.copyWith(
            color: AppColors.textMuted,
          ),
          filled: true,
          fillColor: AppColors.bgElevated,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(12),
            child: CustomIcon(
              AppIcons.search,
              size: 18,
              color: AppColors.textSecondary,
            ),
          ),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) {
              if (value.text.isEmpty) return const SizedBox.shrink();
              return IconButton(
                onPressed: () {
                  controller.clear();
                  onClear?.call();
                  onChanged?.call('');
                },
                icon: const CustomIcon(
                  AppIcons.closeMuted,
                  size: 18,
                  color: AppColors.textMuted,
                ),
              );
            },
          ),
          border: const OutlineInputBorder(
            borderRadius: AppRadius.input,
            borderSide: BorderSide(color: AppColors.borderSubtle),
          ),
          enabledBorder: const OutlineInputBorder(
            borderRadius: AppRadius.input,
            borderSide: BorderSide(color: AppColors.borderSubtle),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: AppRadius.input,
            borderSide: BorderSide(color: AppColors.textPrimary),
          ),
        ),
      ),
    );
  }
}
