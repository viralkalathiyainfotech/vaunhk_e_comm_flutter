import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_icons.dart';
import '../../core/constants/app_text_styles.dart';
import 'custom_icon.dart';

/// Persistent 5-tab NavigationBar matching Figma (`HOME`, `VAULT`, `SEARCH`, `CART`, `SETTINGS`) pixel-for-pixel.
class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.cartBadgeCount = 0,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final int cartBadgeCount;

  static const _items = [
    _NavSpec('HOME', AppIcons.navHome, AppIcons.navHomeActive),
    _NavSpec('VAULT', AppIcons.navVault, AppIcons.navVaultActive),
    _NavSpec('SEARCH', AppIcons.navSearch, AppIcons.navSearchActive),
    _NavSpec('CART', AppIcons.navCart, AppIcons.navCart),
    _NavSpec('PROFILE', AppIcons.navProfile, AppIcons.navProfile),
  ];

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).colorScheme.surface;
    final activeColor = AppColors.textPrimary;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: const Border(
          top: BorderSide(color: AppColors.borderSubtle, width: 1),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 8, left: 8, right: 8),
          child: Row(
            children: List.generate(_items.length, (i) {
              final spec = _items[i];
              final isSelected = i == currentIndex;
              final iconAsset = isSelected ? spec.activeIcon : spec.icon;
              // Cart & Settings reuse single vector asset so tint cleanly reflects selection
              final Color? tint = (i >= 3)
                  ? (isSelected ? activeColor : AppColors.textMuted)
                  : null;

              return Expanded(
                child: InkWell(
                  onTap: () => onTap(i),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CustomIcon(
                            iconAsset,
                            size: 28,
                            color: tint,
                          ),
                          if (i == 3 && cartBadgeCount > 0)
                            Positioned(
                              right: -6,
                              top: -3,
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
                                    '$cartBadgeCount',
                                    style: AppTextStyles.uiBadge.copyWith(
                                      fontSize: 9,
                                      color: AppColors.textOnBrand,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        spec.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.paragraphMicroMedium.copyWith(
                          fontSize: 12,
                          height: 14 / 12,
                          letterSpacing: 0.12,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? activeColor : AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavSpec {
  const _NavSpec(this.label, this.icon, this.activeIcon);
  final String label;
  final String icon;
  final String activeIcon;
}
