import 'dart:async';
import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/custom_icon.dart';

/// In-app camera capture screen for profile photos.
/// Keeps capture inside the app process so low-RAM Android devices do not
/// kill the backgrounded Flutter engine via LMKD when launching MIUI camera.
class CameraCaptureView extends StatefulWidget {
  const CameraCaptureView({
    super.key,
    this.camerasLoader,
  });

  /// Optional camera discovery callback for deterministic widget tests.
  final Future<List<CameraDescription>> Function()? camerasLoader;

  @override
  State<CameraCaptureView> createState() => _CameraCaptureViewState();
}

class _CameraCaptureViewState extends State<CameraCaptureView>
    with WidgetsBindingObserver {
  CameraController? _cameraController;
  List<CameraDescription> _cameras = const [];
  int _selectedIndex = 0;
  bool _isInitializing = true;
  bool _isCapturing = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_initCameras());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    final controller = _cameraController;
    _cameraController = null;
    if (controller != null) {
      unawaited(controller.dispose());
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _cameraController;
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      if (controller != null) {
        _cameraController = null;
        unawaited(controller.dispose());
      }
      return;
    }

    if (state == AppLifecycleState.resumed &&
        _cameras.isNotEmpty &&
        _cameraController == null &&
        !_isInitializing) {
      unawaited(_initializeController(_cameras[_selectedIndex]));
    }
  }

  Future<void> _initCameras() async {
    setState(() {
      _isInitializing = true;
      _errorMessage = null;
    });

    try {
      final loader = widget.camerasLoader ?? availableCameras;
      final cameras = await loader();
      if (!mounted) return;

      if (cameras.isEmpty) {
        setState(() {
          _cameras = const [];
          _isInitializing = false;
          _errorMessage = 'No camera is available on this device.';
        });
        return;
      }

      final frontIndex = cameras.indexWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
      );
      _cameras = cameras;
      _selectedIndex = frontIndex >= 0 ? frontIndex : 0;

      await _initializeController(_cameras[_selectedIndex]);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isInitializing = false;
        _errorMessage = 'Unable to open camera. Please check camera permission.';
      });
    }
  }

  Future<void> _initializeController(CameraDescription description) async {
    final previous = _cameraController;
    _cameraController = null;
    if (previous != null) {
      await previous.dispose();
    }

    final controller = CameraController(
      description,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    try {
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _cameraController = controller;
        _isInitializing = false;
        _errorMessage = null;
      });
    } on CameraException catch (error) {
      await controller.dispose();
      if (!mounted) return;
      setState(() {
        _isInitializing = false;
        _errorMessage = error.description ?? 'Unable to initialize camera preview.';
      });
    } catch (_) {
      await controller.dispose();
      if (!mounted) return;
      setState(() {
        _isInitializing = false;
        _errorMessage = 'Unable to initialize camera preview.';
      });
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2 || _isInitializing || _isCapturing) return;
    setState(() {
      _isInitializing = true;
      _selectedIndex = (_selectedIndex + 1) % _cameras.length;
    });
    await _initializeController(_cameras[_selectedIndex]);
  }

  Future<void> _takePhoto() async {
    final controller = _cameraController;
    if (controller == null ||
        !controller.value.isInitialized ||
        _isCapturing ||
        _isInitializing) {
      return;
    }

    setState(() => _isCapturing = true);
    try {
      final XFile file = await controller.takePicture();
      final Uint8List bytes = await file.readAsBytes();
      if (!mounted) return;
      if (bytes.isEmpty) {
        setState(() {
          _isCapturing = false;
          _errorMessage = 'Captured photo was empty. Please try again.';
        });
        return;
      }
      Get.back<dynamic>(result: bytes);
    } on CameraException catch (error) {
      if (!mounted) return;
      setState(() {
        _isCapturing = false;
        _errorMessage = error.description ?? 'Could not capture photo.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isCapturing = false;
        _errorMessage = 'Could not capture photo.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _cameraController;
    final hasPreview =
        controller != null && controller.value.isInitialized && _errorMessage == null;

    return Scaffold(
      backgroundColor: AppColors.textPrimary,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: _isCapturing ? null : () => Get.back<dynamic>(),
                    icon: const Icon(Icons.close, color: AppColors.bgSurface),
                    tooltip: 'Close',
                  ),
                  Expanded(
                    child: Text(
                      'TAKE PROFILE PHOTO',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.paragraphSmallBold.copyWith(
                        color: AppColors.bgSurface,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                  if (_cameras.length > 1)
                    IconButton(
                      onPressed: _isInitializing || _isCapturing ? null : _switchCamera,
                      icon: const Icon(
                        Icons.cameraswitch_outlined,
                        color: AppColors.bgSurface,
                      ),
                      tooltip: 'Switch camera',
                    )
                  else
                    const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    color: Colors.black,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (hasPreview)
                          _CameraPreviewFrame(controller: controller)
                        else if (_isInitializing)
                          const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.bgSurface,
                              strokeWidth: 2,
                            ),
                          )
                        else
                          _CameraErrorState(
                            message: _errorMessage ?? 'Camera unavailable.',
                            onRetry: _initCameras,
                          ),
                        if (hasPreview)
                          IgnorePointer(
                            child: Center(
                              child: Container(
                                width: 220,
                                height: 220,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.bgSurface.withValues(alpha: 0.55),
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: hasPreview && !_isCapturing ? _takePhoto : null,
                    child: Container(
                      width: 72,
                      height: 72,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: hasPreview
                              ? AppColors.bgSurface
                              : AppColors.bgSurface.withValues(alpha: 0.35),
                          width: 3,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isCapturing
                              ? AppColors.brandPrimary
                              : hasPreview
                                  ? AppColors.bgSurface
                                  : AppColors.bgSurface.withValues(alpha: 0.35),
                        ),
                        child: _isCapturing
                            ? const Padding(
                                padding: EdgeInsets.all(18),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.bgSurface,
                                ),
                              )
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CameraPreviewFrame extends StatelessWidget {
  const _CameraPreviewFrame({required this.controller});

  final CameraController controller;

  @override
  Widget build(BuildContext context) {
    final previewSize = controller.value.previewSize;
    final isPortrait = MediaQuery.orientationOf(context) == Orientation.portrait;
    final width = previewSize == null
        ? 720.0
        : (isPortrait ? previewSize.height : previewSize.width);
    final height = previewSize == null
        ? 1280.0
        : (isPortrait ? previewSize.width : previewSize.height);

    return FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(
        width: width,
        height: height,
        child: CameraPreview(controller),
      ),
    );
  }
}

class _CameraErrorState extends StatelessWidget {
  const _CameraErrorState({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CustomIcon(
              AppIcons.uploadCloud,
              size: 36,
              color: AppColors.bgSurface,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.paragraphSmall.copyWith(
                color: AppColors.bgSurface,
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: onRetry,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.bgSurface),
                foregroundColor: AppColors.bgSurface,
              ),
              child: const Text('RETRY'),
            ),
          ],
        ),
      ),
    );
  }
}
