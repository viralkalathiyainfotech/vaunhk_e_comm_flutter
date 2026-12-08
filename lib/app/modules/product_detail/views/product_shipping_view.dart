import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_app_bar.dart';

/// Full-screen Shipping & Delivery page matching Figma `Product Detail Page ~ Shipping & Returns` (`4154:14005`).
class ProductShippingView extends StatefulWidget {
  const ProductShippingView({super.key});

  @override
  State<ProductShippingView> createState() => _ProductShippingViewState();
}

class _ProductShippingViewState extends State<ProductShippingView> {
  late final TapGestureRecognizer _returnsTapRecognizer;

  @override
  void initState() {
    super.initState();
    _returnsTapRecognizer = TapGestureRecognizer()
      ..onTap = () => Get.toNamed<void>(Routes.legal);
  }

  @override
  void dispose() {
    _returnsTapRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bodyStyle = AppTextStyles.paragraphDefault.copyWith(
      color: AppColors.textSecondary,
      height: 26 / 16,
    );

    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(
        title: 'Shipping & Delivery',
        backgroundColor: AppColors.bgCanvas,
      ),
      body: ResponsiveContainer(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Standard shipping', style: bodyStyle),
                const SizedBox(height: 12),
                Text(
                  'Delivery in 3-7 working days\nComplimentary',
                  style: bodyStyle,
                ),
                const SizedBox(height: 12),
                Text('In-store pickup', style: bodyStyle),
                const SizedBox(height: 12),
                Text(
                  'Pick up your order from one of our stores',
                  style: bodyStyle,
                ),
                const SizedBox(height: 12),
                Text('Returns', style: bodyStyle),
                const SizedBox(height: 12),
                Text(
                  'You can request a return within 14 days of the delivery date.',
                  style: bodyStyle,
                ),
                const SizedBox(height: 12),
                Text(
                  'We provide a free pickup service at your home.',
                  style: bodyStyle,
                ),
                const SizedBox(height: 12),
                RichText(
                  text: TextSpan(
                    style: bodyStyle,
                    children: [
                      const TextSpan(
                        text: 'You can find more information in the ',
                      ),
                      TextSpan(
                        text: 'Returns and Refunds',
                        recognizer: _returnsTapRecognizer,
                        style: bodyStyle.copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.textSecondary,
                        ),
                      ),
                      const TextSpan(text: ' section.'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
