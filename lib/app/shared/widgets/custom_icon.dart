import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Renders crisp Figma SVG vector icons and brand marks from local assets.
class CustomIcon extends StatelessWidget {
  const CustomIcon(
    this.assetPath, {
    super.key,
    this.size = 24,
    this.width,
    this.height,
    this.color,
    this.fit = BoxFit.contain,
    this.semanticsLabel,
  });

  final String assetPath;
  final double size;
  final double? width;
  final double? height;
  final Color? color;
  final BoxFit fit;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      width: width ?? size,
      height: height ?? size,
      fit: fit,
      semanticsLabel: semanticsLabel,
      colorFilter:
          color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
    );
  }
}
