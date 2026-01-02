import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/get_started/get_started.dart';

class CameraScanPage extends StatefulWidget {
  const CameraScanPage({super.key});

  @override
  State<CameraScanPage> createState() => _CameraScanPageState();
}

class _CameraScanPageState extends State<CameraScanPage> with AppContextMixin, WidgetsBindingObserver {
  CameraController? _controller;
  bool _isInitializing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final container = ProviderScope.containerOf(context, listen: false);
    if (state == AppLifecycleState.paused) {
      _controller?.dispose();
      _controller = null;
      container.read(getStartedProvider.notifier).setCameraInitialized(false);
    }
  }

  Future<void> _initializeCamera(WidgetRef ref, dynamic notifier, bool isFrontSide) async {
    if (_isInitializing) return;
    _isInitializing = true;

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      final cameraDescription = cameras.firstWhere(
        (camera) => camera.lensDirection == (isFrontSide ? CameraLensDirection.front : CameraLensDirection.back),
        orElse: () => cameras.first,
      );

      await _controller?.dispose();

      _controller = CameraController(
        cameraDescription,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _controller!.initialize();

      notifier.setCameraInitialized(true);

      if (mounted) setState(() {});
    } catch (e) {
      debugPrint("Camera Init Error: $e");
    } finally {
      _isInitializing = false;
    }
  }

  Future<void> _handleZoom(WidgetRef ref, GetStarted notifier, bool zoomIn, double currentZoom) async {
    if (_controller == null) return;

    double newZoom = zoomIn ? currentZoom + 0.2 : currentZoom - 0.2;

    if (newZoom < 1.0) newZoom = 1.0;
    if (newZoom > 3.0) newZoom = 3.0;

    await _controller!.setZoomLevel(newZoom);
    notifier.updateZoomLevel(newZoom);
  }

  Future<void> _captureImage(GetStarted notifier, bool isFront) async {
    // if (_controller == null || !_controller!.value.isInitialized) return;
    //
    // notifier.setCapturing(true);
    // try {
    //   final XFile file = await _controller!.takePicture();
    //   notifier.imageCaptured(file.path);
    //   debugPrint("Picture taken: ${file.path}");
    //   NavigationHelper.push(PersonalDataPage());
    // } catch (e) {
    //   debugPrint("Capture Error: $e");
    // } finally {
    //   notifier.setCapturing(false);
    // }
    NavigationHelper.push(PersonalDataPage());
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final state = ref.watch(getStartedProvider);
        final notifier = ref.read(getStartedProvider.notifier);

        if (!state.isCameraInitialized && !_isInitializing) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _initializeCamera(ref, notifier, state.isFrontSide);
          });
        }

        return CAuthBaseView(
          onBackTap: () => NavigationHelper.pop(),
          title: AppStrings.scanYourId,
          subtitle: state.isFrontSide
              ? AppStrings.placeYourFrontSideOfIDInsideFrame
              : AppStrings.placeYourBackSideOfIDInsideFrame,
          isContentPadding: false,
          child: Stack(
            children: [
              /// Camera View
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(c.sizes.radius20)),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.black,
                  child: state.isCameraInitialized && _controller != null && _controller!.value.isInitialized
                      ? CameraPreview(_controller!)
                      : const Center(child: CircularProgressIndicator(color: AppColors.white)),
                ),
              ),

              /// Controls Overlay
              Positioned(
                top: 30,
                left: 0,
                right: 0,
                bottom: 30,
                child: Column(
                  children: [
                    /// Toggle Switch Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.frontSide,
                          style: semiBoldStyle.copyWith(
                            color: state.isFrontSide ? AppColors.white : AppColors.white.withAlpha(180),
                            fontSize: c.sizes.fontSize14,
                          ),
                        ),

                        Padding(
                          padding: c.paddings.horizontal20,
                          child: FlutterSwitch(
                            value: state.isFrontSide,
                            height: 28,
                            width: 50,
                            padding: 1.0,
                            activeColor: AppColors.primary,
                            inactiveColor: AppColors.primary,
                            switchBorder: Border.all(color: AppColors.white),
                            onToggle: (val) => notifier.toggleCameraSide(),
                          ),
                        ),

                        Text(
                          AppStrings.backSide,
                          style: semiBoldStyle.copyWith(
                            color: !state.isFrontSide ? AppColors.white : AppColors.white.withAlpha(180),
                            fontSize: c.sizes.fontSize14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: c.sizes.height(context) * 0.07),

                    /// Guide Frame
                    SizedBox(
                      height: c.sizes.height(context) * 0.25,
                      width: c.sizes.width(context),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [AppAssets.topPreviewSvg, AppAssets.bottomPreviewSvg],
                      ),
                    ),
                    const Expanded(child: SizedBox()),

                    /// Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// Camera Zoom Out
                        GestureDetector(
                          onTap: () => state.isCameraInitialized ? _handleZoom(ref, notifier, false, state.zoomLevel) : null,
                          child: Container(
                            height: 28,
                            width: 28,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.white.withAlpha(130)),
                            child: Center(child: AppAssets.minusSvg),
                          ),
                        ),

                        /// Capture Button
                        Padding(
                          padding: c.paddings.horizontal20,
                          child: GestureDetector(
                            onTap: () {
                              if (!state.isCapturing) {
                                _captureImage(notifier, state.isFrontSide);
                              }
                            },
                            child: Container(
                              height: 60,
                              width: 60,
                              padding: c.paddings.all2,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.transparent,
                                border: Border.all(width: 2.0, color: AppColors.white),
                              ),
                              child: state.isCapturing
                                  ? const Padding(
                                      padding: EdgeInsets.all(10),
                                      child: CircularProgressIndicator(color: AppColors.white),
                                    )
                                  : Container(
                                      decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.white),
                                    ),
                            ),
                          ),
                        ),

                        /// Camera Zoom In
                        GestureDetector(
                          onTap: () => state.isCameraInitialized ? _handleZoom(ref, notifier, true, state.zoomLevel) : null,
                          child: Container(
                            height: 28,
                            width: 28,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.white.withAlpha(130)),
                            child: Center(child: AppAssets.plusSvg),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
