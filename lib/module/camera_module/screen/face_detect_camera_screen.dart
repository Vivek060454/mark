import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/camera_module/controller/camera_controller.dart';
import 'package:mark_app/module/camera_module/screen/open_camera_image_screen.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:sensors_plus/sensors_plus.dart';

class FaceDetectCameraScreen extends StatefulWidget {
  final int? index;
  final bool? uploadOnTheGo;
  final bool? beforeImage;
  final int checkRoutes;

  const FaceDetectCameraScreen(
      {super.key, this.index, this.uploadOnTheGo, this.checkRoutes = 1, this.beforeImage = false});

  @override
  State<FaceDetectCameraScreen> createState() => _FaceDetectCameraScreenState();
}

class _FaceDetectCameraScreenState extends State<FaceDetectCameraScreen> {
  final CameraControllerX controller = Get.find();
  StreamSubscription? accelerometerSubscription;
  String message = '';

  @override
  void initState() {
    controller.detectedObjects?.clear();
    controller.isActive.value = true;
    controller.personDetect.value = false;
    controller.isLowLight.value = false;
    controller.isFrontCamera.value = false;
    controller.initializeBackCamera();
    controller.loadModel();
    accelerometerSubscription = SensorsPlatform.instance.accelerometerEventStream().listen((event) {
      if ((controller.detectedObjects ?? []).isNotEmpty) {
        controller.detectedObjects?.forEach(
          (element) {
            if (element.classIndex == 0) {
              controller.personDetect.value = true;
            } else {
              controller.personDetect.value = false;
            }
          },
        );
      } else {
        controller.personDetect.value = false;
      }
      detectTilt(
        x: event.x,
        personDetect: controller.personDetect.value,
      );
    });
    // TODO: implement initState
    super.initState();
  }

  void detectTilt({required double x, required bool personDetect}) {
    const tiltThreshold = 1.5;
    if (x > tiltThreshold) {
      if (personDetect) {
        setState(() => message = AppString().humanInFrameAndCameraIsTiltedToTheLeft);
      } else {
        setState(() => message = AppString().cameraIsTiltedToTheLeft);
      }
    } else if (x < -tiltThreshold) {
      if (personDetect) {
        setState(() => message = AppString().humanInFrameAndCameraIsTiltedToTheRight);
      } else {
        setState(() => message = AppString().cameraIsTiltedToTheRight);
      }
    } else {
      if (personDetect) {
        setState(() => message = AppString().humanInFrame);
      } else {
        setState(() => message = '');
      }
    }
  }

  @override
  void dispose() {
    print('dispose ----- ');
    accelerometerSubscription?.cancel();
    controller.cameraController.dispose();
    controller.isActive.value = false;
    controller.isFlashOn.value = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Obx(
        () => SafeArea(
          child: Stack(
            children: [
              /// camera view and bottom buttons
              Column(
                children: [
                  !controller.cameraController.value.isInitialized
                      ? Expanded(
                          child: loadingWidget(),
                        )
                      : Stack(
                          children: [
                            Transform(
                              alignment: Alignment.center,
                              transform: controller.isFrontCamera.value
                                  ? (Matrix4.identity()..scale(-1.0, 1.0))
                                  : Matrix4.identity(),
                              child: GestureDetector(
                                onTapUp: (details) {
                                  controller.onTapFocus(details);
                                  controller.showFocus(details.localPosition);
                                },
                                onScaleStart: (details) {
                                  controller.previousZoom.value = controller.isZooming.value;
                                },
                                onScaleUpdate: (ScaleUpdateDetails details) {
                                  const sensitivityFactor = 0.05;
                                  double scaleChange = details.scale - 1.0;

                                  double newZoom = controller.previousZoom.value + scaleChange * sensitivityFactor;

                                  newZoom = newZoom.clamp(0.6, 10);

                                  controller.zoom(newZoom);

                                  controller.previousZoom.value = newZoom;
                                },
                                child: CameraPreview(controller.cameraController),
                              ),
                            ),
                            if (controller.showFocusIndicator.value && controller.focusPosition != null)
                              Positioned(
                                top: controller.focusPosition!.dy - 25,
                                left: controller.focusPosition!.dx - 25,
                                child: Icon(
                                  Icons.circle,
                                  size: 50,
                                  color: AppColors.white.withOpacity(0.8),
                                ),
                              ),
                          ],
                        ),
                ],
              ),
              if (controller.detectedObject.value == 'Model loaded successfully!' &&
                  controller.showHint.value == false &&
                  (controller.detectedObjects ?? []).isNotEmpty)
                controller.boundingBoxes2(controller.detectedObjects ?? []),

              // /// zoom slider
              // if (controller.cameraController.value.isInitialized)
              //   Positioned(
              //     right: 5,
              //     top: MediaQuery.of(context).size.height / 3.7,
              //     child: Align(
              //       alignment: Alignment.topRight,
              //       child: SizedBox(
              //         height: 250,
              //         child: RotatedBox(
              //           quarterTurns: 3,
              //           child: Slider(
              //             value: controller.isZooming.value,
              //             min: 1.0,
              //             max: controller.maxZoom.value,
              //             onChanged: (value) => controller.zoom(value),
              //             activeColor: AppColors.primaryColor1,
              //             inactiveColor: AppColors.white,
              //             thumbColor: AppColors.primaryColor1,
              //           ),
              //         ),
              //       ),
              //     ),
              //   ),

              /// bottom buttons
              if (controller.cameraController.value.isInitialized)
                Padding(
                  padding: EdgeInsets.only(
                    bottom: 20,
                    right: widget.index != null
                        ? MediaQuery.of(context).size.width / 5.5
                        : MediaQuery.of(context).size.width / 50,
                  ),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColors.primaryColor1,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: IconButton(
                              icon: Icon(
                                controller.isFlashOn.value ? Icons.flash_on : Icons.flash_off,
                                color: Colors.white,
                              ),
                              onPressed: controller.toggleFlash,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColors.primaryColor1,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: IconButton(
                              icon: const Icon(
                                Icons.camera,
                                color: Colors.white,
                                size: 30,
                              ),
                              onPressed: () async {
                                final image = await controller.cameraController.takePicture();
                                await Get.to(
                                  () => OpenCameraImageScreen(
                                    imagePath: image.path,
                                    index: widget.index,
                                    uploadOnTheGo: widget.uploadOnTheGo,
                                    checkRoutes: widget.checkRoutes,
                                    beforeImage: widget.beforeImage,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        if (widget.index == null) const SizedBox(width: 20),
                        if (widget.index == null)
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: AppColors.primaryColor1,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(3.0),
                              child: IconButton(
                                icon: const Icon(
                                  Icons.switch_camera,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  controller.detectedObjects?.clear();
                                  controller.switchCamera();
                                },
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

              /// low light
              if (controller.isLowLight.value)
                Positioned(
                  right: MediaQuery.of(context).size.width / 2.35,
                  bottom: MediaQuery.of(context).size.height / 5,
                  child: Container(
                    color: Colors.black54,
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      AppString().lowLight,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

              /// ultra wide
              if (controller.minZoom.value < 0.9)
                Positioned(
                  right: MediaQuery.of(context).size.width / 2.2,
                  bottom: MediaQuery.of(context).size.height / 7,
                  child: GestureDetector(
                    onTap: () {
                      controller.zoom(controller.minZoom.value);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                      child: const Text(
                        '0.5x',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

              /// reset zoom to 1x
              if (controller.isZooming.value != 1.0)
                Positioned(
                  right: MediaQuery.of(context).size.width / 20,
                  bottom: MediaQuery.of(context).size.height / 7,
                  child: GestureDetector(
                    onTap: () {
                      controller.zoom(1);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                      child: const Text(
                        '1x',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

              /// model loading indicator
              if (controller.detectedObject.value == 'Detecting...')
                Center(
                  child: loadingWidget(),
                ),

              /// init message to hold camera straight
              if (controller.detectedObject.value == 'Model loaded successfully!' && controller.showHint.value)
                Center(
                  child: Container(
                    color: Colors.black54,
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      AppString().pleaseKeepTheCameraSteadyWeAreAnalyzingForAnyHumanDetection,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

              /// human detection and camera tilt message
              if (controller.detectedObject.value == 'Model loaded successfully!' &&
                  !controller.showHint.value &&
                  message.isNotEmpty)
                Center(
                  child: Container(
                    color: Colors.black54,
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      message,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
