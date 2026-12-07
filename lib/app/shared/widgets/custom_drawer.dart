import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_icons.dart';
import '../../core/constants/app_text_styles.dart';
import 'custom_icon.dart';

/// Reusable slide-over drawer panel matching Figma Filter Sidebar & Account Drawer patterns.
class CustomDrawer extends StatelessWidget {
  const CustomDrawer({
    super.key,
    required this.title,
    required this.child,
    this.footer,
    this.onReset,
    this.resetLabel = 'Clear all',
  });

  final String title;
  final Widget child;
  final Widget? footer;
  final VoidCallback? onReset;
  final String resetLabel;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final width = (MediaQuery.sizeOf(context).width * 0.88)
        .clamp(280.0, AppDimensions.drawerMaxWidth);

    return Drawer(
      width: width,
      backgroundColor: surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title.toUpperCase(),
                      style: AppTextStyles.paragraphDefaultBold.copyWith(
                        color: onSurface,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  if (onReset != null)
                    TextButton(
                      onPressed: onReset,
                      child: Text(
                        resetLabel,
                        style: AppTextStyles.paragraphMicroMedium.copyWith(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  IconButton(
                    onPressed: () => Get.back<void>(),
                    icon: CustomIcon(AppIcons.close, size: 22, color: onSurface),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(child: child),
            if (footer != null) ...[
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(16),
                child: footer!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
