import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../data/models/user_model.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_image.dart';
import '../controllers/account_controller.dart';

/// Reusable circular member avatar displaying uploaded bytes, preset portrait, initials, or upload icon.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.user,
    this.size = 64,
    this.showUploadIcon = false,
    this.isUploading = false,
    this.onTap,
  });

  final UserModel user;
  final double size;
  final bool showUploadIcon;
  final bool isUploading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (user.avatarBytes != null) {
      content = ClipOval(
        child: Image.memory(
          user.avatarBytes!,
          width: size,
          height: size,
          cacheWidth: 512,
          fit: BoxFit.cover,
          gaplessPlayback: true,
          errorBuilder: (context, error, stackTrace) {
            return Center(
              child: showUploadIcon
                  ? const CustomIcon(
                      AppIcons.uploadCloud,
                      size: 28,
                      color: AppColors.textOnBrand,
                    )
                  : Text(
                      user.initials,
                      style: AppTextStyles.displayH4.copyWith(
                        color: AppColors.textOnBrand,
                      ),
                    ),
            );
          },
        ),
      );
    } else if (user.avatarAsset.isNotEmpty) {
      content = ClipOval(
        child: CustomImage(
          user.avatarAsset,
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      );
    } else if (showUploadIcon) {
      content = const Center(
        child: CustomIcon(
          AppIcons.uploadCloud,
          size: 28,
          color: AppColors.textOnBrand,
        ),
      );
    } else {
      content = Center(
        child: Text(
          user.initials,
          style: AppTextStyles.displayH4.copyWith(
            color: AppColors.textOnBrand,
          ),
        ),
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(size / 2),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              color: AppColors.brandPrimary,
              shape: BoxShape.circle,
            ),
            child: isUploading
                ? const Center(
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.textOnBrand,
                      ),
                    ),
                  )
                : content,
          ),
          if (onTap != null && user.hasCustomAvatar)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: AppColors.bgSurface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.borderSubtle),
                ),
                child: const Icon(
                  Icons.camera_alt_outlined,
                  size: 13,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Modal bottom sheet allowing gallery upload, camera capture, preset portraits, or removal.
class ProfilePhotoSheet extends StatelessWidget {
  const ProfilePhotoSheet({super.key, required this.controller});

  final AccountController controller;

  static const List<String> _atelierPortraits = [
    AppImages.lookbook01,
    AppImages.lookbook02,
    AppImages.lookbook03,
    AppImages.lookbook04,
  ];

  static Future<void> show(AccountController controller) {
    return Get.bottomSheet<void>(
      ProfilePhotoSheet(controller: controller),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.overlayScrim,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.bgSurface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            ),
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
            child: SafeArea(
              top: false,
              child: SingleChildScrollView(
                child: Obx(() {
                  final user = controller.user.value;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Profile Photo',
                              style: AppTextStyles.displayH4.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => Get.back<void>(),
                            borderRadius: BorderRadius.circular(18),
                            child: const Padding(
                              padding: EdgeInsets.all(4),
                              child: CustomIcon(
                                AppIcons.closeX,
                                size: 22,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Upload a photo from your device or choose an Atelier portrait.',
                        style: AppTextStyles.paragraphSmall.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _PhotoActionTile(
                        icon: Icons.photo_library_outlined,
                        label: 'Choose from Gallery',
                        onTap: () {
                          Get.back<void>();
                          controller.pickProfileImage(ImageSource.gallery);
                        },
                      ),
                      const SizedBox(height: 12),
                      _PhotoActionTile(
                        icon: Icons.camera_alt_outlined,
                        label: 'Take a Photo',
                        onTap: () {
                          Get.back<void>();
                          controller.captureFromInAppCamera();
                        },
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'ATELIER PORTRAITS',
                        style: AppTextStyles.paragraphMicroBold.copyWith(
                          color: AppColors.textMuted,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: List.generate(_atelierPortraits.length, (i) {
                          final asset = _atelierPortraits[i];
                          final active =
                              user.avatarBytes == null &&
                              user.avatarAsset == asset;
                          return Padding(
                            padding: EdgeInsets.only(
                              right: i == _atelierPortraits.length - 1 ? 0 : 12,
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(28),
                              onTap: () {
                                Get.back<void>();
                                controller.selectPresetAvatar(asset);
                              },
                              child: Container(
                                width: 56,
                                height: 56,
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: active
                                        ? AppColors.brandPrimary
                                        : AppColors.borderSubtle,
                                    width: active ? 2 : 1,
                                  ),
                                ),
                                child: ClipOval(
                                  child: CustomImage(asset, fit: BoxFit.cover),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      if (user.hasCustomAvatar) ...[
                        const SizedBox(height: 18),
                        _PhotoActionTile(
                          icon: Icons.delete_outline,
                          label: 'Remove Current Photo',
                          color: AppColors.stateError,
                          onTap: () {
                            Get.back<void>();
                            controller.removeProfilePhoto();
                          },
                        ),
                      ],
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PhotoActionTile extends StatelessWidget {
  const _PhotoActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.textPrimary,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: AppRadius.productImage,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: const BoxDecoration(
          color: AppColors.bgCanvas,
          borderRadius: AppRadius.productImage,
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.paragraphDefault.copyWith(
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
