import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/splash_controller.dart';

/// Initial VAUNHK brand splash matching Figma frame `3497:36137`.
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Get.find<SplashController>().startSplashSequence();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CustomIcon(
                AppIcons.logoFull,
                width: 210,
                height: 38,
              ),
              const SizedBox(height: 14),
              Text(
                'SARTORIAL ARCHITECTURE // SS26',
                style: AppTextStyles.telemetryLabel.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
