import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:face_camera/face_camera.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';

class FaceDetectCameraScreen extends StatefulWidget {
  final bool fromMitForm;

  const FaceDetectCameraScreen({super.key, required this.fromMitForm});

  @override
  State<FaceDetectCameraScreen> createState() => _FaceDetectCameraScreenState();
}

class _FaceDetectCameraScreenState extends State<FaceDetectCameraScreen> {
  File? _capturedImage;
  final BottomNavController bottomNavController = Get.find();

  late FaceCameraController controller;
  FaceDetectorMode faceDetectorMode = FaceDetectorMode.accurate;
  String tiltMessage = '';
  StreamSubscription? accelerometerSubscription;

  @override
  void initState() {
    controller = FaceCameraController(
      ignoreFacePositioning: true,
      performanceMode: faceDetectorMode,
      imageResolution: ImageResolution.max,
      defaultFlashMode: CameraFlashMode.auto,
      autoCapture: true,
      defaultCameraLens: CameraLens.back,
      onCapture: (File? image) async {
        setState(() => _capturedImage = image);
      },
      onFaceDetected: (Face? face) {
        //Do something
      },
    );
    accelerometerSubscription = SensorsPlatform.instance.accelerometerEventStream().listen((event) {
      detectTilt(event.x);
    });
    super.initState();
  }

  void detectTilt(double x) {
    const tiltThreshold = 1.5;
    if (x > tiltThreshold) {
      setState(() => tiltMessage = 'Camera is tilted to the left!');
    } else if (x < -tiltThreshold) {
      setState(() => tiltMessage = 'Camera is tilted to the right!');
    } else {
      setState(() => tiltMessage = '');
    }
  }

  @override
  void dispose() {
    accelerometerSubscription?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _capturedImage != null ? AppColors.white : AppColors.black,
      // appBar: const CustomAppBar(
      //   title: "MIT Form",
      //   showProfile: false,
      // ),
      body: Stack(
        children: [
          Builder(
            builder: (context) {
              if (_capturedImage != null) {
                return SafeArea(
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: Column(
                      // alignment: Alignment.bottomCenter,
                      children: [
                        SizedBox(
                          // height: MediaQuery.of(context).size.height - 100,
                          child: Image.file(
                            _capturedImage!,
                            fit: BoxFit.fill,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () async {
                                await controller.startImageStream();
                                setState(() => _capturedImage = null);
                              },
                              child: const Text(
                                'NO',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                              ),
                            ),
                            const SizedBox(width: 20),
                            ElevatedButton(
                              onPressed: () async {
                                if (widget.fromMitForm) {
                                  Get.back(result: [
                                    {'file': _capturedImage}
                                  ]);
                                } else {
                                  bottomNavController.pageController.animateToPage(
                                    1,
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeInOut,
                                  );
                                }
                              },
                              child: const Text(
                                'YES',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }
              return SmartFaceCamera(
                controller: controller,
                showCameraLensControl: !widget.fromMitForm,
                messageBuilder: (context, face) {
                  // if (face == null) {
                  //   return _message('Place your face in the camera');
                  // }
                  // if (!face.wellPositioned) {
                  //   return _message('Center your face in the square');
                  // }
                  return const SizedBox.shrink();
                },
              );
            },
          ),
          if (tiltMessage.isNotEmpty && _capturedImage == null)
            Positioned(
              bottom: 100,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  tiltMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _message(String msg) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 55, vertical: 15),
        child: Text(
          msg,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            height: 1.5,
            fontWeight: FontWeight.w400,
          ),
        ),
      );
}
