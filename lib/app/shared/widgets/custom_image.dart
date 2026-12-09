import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Renders local Figma photographic assets with safe clipping and aspect scaling.
class CustomImage extends StatelessWidget {
  const CustomImage(
    this.assetPath, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
    this.alignment = Alignment.center,
    this.colorOverlay,
  });

  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final AlignmentGeometry alignment;
  final Color? colorOverlay;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context).clamp(1.0, 2.5);
    final int resolvedCacheWidth = (width != null && width!.isFinite && width! > 0)
        ? (width! * dpr).round().clamp(64, 1080)
        : 720;

    Widget image = Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      cacheWidth: resolvedCacheWidth,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: AppColors.bgElevated,
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_outlined,
            color: AppColors.textMuted,
            size: 28,
          ),
        );
      },
    );

    if (colorOverlay != null) {
      image = Stack(
        fit: StackFit.passthrough,
        children: [
          image,
          Positioned.fill(
            child: ColoredBox(color: colorOverlay!),
          ),
        ],
      );
    }

    if (borderRadius != BorderRadius.zero) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: image,
      );
    }
    return image;
  }
}
