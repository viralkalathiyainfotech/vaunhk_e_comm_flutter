import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_icons.dart';
import '../../core/constants/app_text_styles.dart';
import 'custom_icon.dart';

/// Centralized Figma AppHeader matching Home Brand Logo + Wishlist header & Inner Back header.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.isBrandHeader = false,
    this.showBack = true,
    this.onBackPressed,
    this.onWishlistPressed,
    this.wishlistCount = 0,
    this.actions,
    this.backgroundColor,
    this.showBottomBorder = true,
  });

  final String? title;
  final bool isBrandHeader;
  final bool showBack;
  final VoidCallback? onBackPressed;
  final VoidCallback? onWishlistPressed;
  final int wishlistCount;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final bool showBottomBorder;

  @override
  Size get preferredSize => const Size.fromHeight(AppDimensions.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ?? AppColors.bgSurface;
    final fg = Theme.of(context).colorScheme.onSurface;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: showBottomBorder
            ? const Border(
                bottom: BorderSide(
                  color: AppColors.borderSubtle,
                  width: 1,
                ),
              )
            : null,
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: AppDimensions.appBarHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: isBrandHeader ? _buildBrandRow(fg) : _buildInnerRow(fg),
          ),
        ),
      ),
    );
  }

  Widget _buildBrandRow(Color fg) {
    return Row(
      children: [
        const CustomIcon(
          AppIcons.logoHeader,
          width: 133,
          height: 24,
        ),
        const Spacer(),
        if (onWishlistPressed != null)
          InkWell(
            onTap: onWishlistPressed,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const CustomIcon(
                    AppIcons.heartOutline,
                    size: 26,
                  ),
                  if (wishlistCount > 0)
                    Positioned(
                      right: -4,
                      top: -4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.brandPrimary,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 15,
                          minHeight: 15,
                        ),
                        child: Center(
                          child: Text(
                            '$wishlistCount',
                            style: AppTextStyles.uiBadge.copyWith(fontSize: 9),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ...?actions,
      ],
    );
  }

  Widget _buildInnerRow(Color fg) {
    return Row(
      children: [
        if (showBack)
          InkWell(
            onTap: onBackPressed ?? () => Get.back<void>(),
            borderRadius: BorderRadius.circular(20),
            child: const Padding(
              padding: EdgeInsets.only(right: 12, top: 6, bottom: 6),
              child: CustomIcon(
                AppIcons.chevronLeft,
                size: 24,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        Expanded(
          child: Text(
            title ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.paragraphNav.copyWith(color: fg),
          ),
        ),
        ...?actions,
      ],
    );
  }
}
