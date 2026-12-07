import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_icons.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_text_styles.dart';
import 'custom_icon.dart';

/// Reusable bottom sheet container matching Figma's rounded-top 20px modal sheets.
class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.bottomAction,
    this.padding = const EdgeInsets.fromLTRB(16, 16, 16, 20),
    this.maxHeightFactor = 0.85,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? bottomAction;
  final EdgeInsetsGeometry padding;
  final double maxHeightFactor;

  static Future<T?> show<T>({
    required String title,
    required Widget child,
    String? subtitle,
    Widget? bottomAction,
    double maxHeightFactor = 0.85,
  }) {
    return Get.bottomSheet<T>(
      CustomBottomSheet(
        title: title,
        subtitle: subtitle,
        bottomAction: bottomAction,
        maxHeightFactor: maxHeightFactor,
        child: child,
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.overlayScrim,
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxH = MediaQuery.sizeOf(context).height * maxHeightFactor;
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Container(
      constraints: BoxConstraints(maxHeight: maxH),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: AppRadius.sheetTop,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.borderMedium,
                  borderRadius: AppRadius.full,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTextStyles.headingMd.copyWith(color: onSurface),
                        ),
                        if (subtitle != null && subtitle!.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            subtitle!,
                            style: AppTextStyles.paragraphSmall,
                          ),
                        ],
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back<void>(),
                    icon: CustomIcon(
                      AppIcons.close,
                      size: 22,
                      color: onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: SingleChildScrollView(
                padding: padding,
                child: child,
              ),
            ),
            if (bottomAction != null) ...[
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: bottomAction!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
