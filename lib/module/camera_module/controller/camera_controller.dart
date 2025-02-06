import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/module/camera_module/widgets/box_widget.dart';
import 'package:mark_app/module/camera_module/widgets/camera_view_singleton.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:pytorch_lite/pytorch_lite.dart';

class CameraControllerX extends GetxController {
  RxBool showHint = false.obs;
  late CameraController cameraController;
  var isFlashOn = false.obs;
  var previousZoom = 1.0.obs;
  var isZooming = 1.0.obs;
  var minZoom = 1.0.obs;
  var maxZoom = 1.0.obs;
  late List<CameraDescription> cameras;
  var isActive = true.obs;
  var isLowLight = false.obs;
  var isFrontCamera = false.obs;
  Offset? focusPosition;
  RxBool showFocusIndicator = false.obs;
  RxInt routeCheck = 0.obs;

  @override
  void onInit() async {
    super.onInit();
    cameras = await availableCameras();
    initializeBackCamera();
  }

  Future<void> initializeBackCamera() async {
    final backCamera = cameras.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.back,
    );
    if (backCamera.toString() == 'null') {
      AppSnackBar.showSnackBar(
        title: AppString().errorWord,
        message: AppString().noBackCameraFound,
      );
      throw Exception("No back camera found");
    } else {
      cameraController = CameraController(
        backCamera,
        ResolutionPreset.veryHigh,
        imageFormatGroup: Platform.isAndroid ? ImageFormatGroup.yuv420 : ImageFormatGroup.bgra8888,
        enableAudio: false,
      );
      await cameraController.initialize().then((_) {
        update();
      });
      minZoom.value = await cameraController.getMinZoomLevel();
      maxZoom.value = await cameraController.getMinZoomLevel();
      isZooming.value = 1.0;
      zoom(1);
      // print('maxZoom --- $maxZoom');
    }
  }

  void switchCamera() async {
    try {
      isFrontCamera.value = !isFrontCamera.value;
      int cameraIndex = isFrontCamera.value ? 1 : 0;
      detectedObjects?.clear();
      cameraController = CameraController(
        cameras[cameraIndex],
        ResolutionPreset.veryHigh,
        imageFormatGroup: Platform.isAndroid ? ImageFormatGroup.yuv420 : ImageFormatGroup.bgra8888,
        enableAudio: false,
      );
      await cameraController.initialize();
      if (isFrontCamera.value) {
        minZoom.value = 1.0;
      } else {
        minZoom.value = await cameraController.getMinZoomLevel();
      }
      maxZoom.value = await cameraController.getMinZoomLevel();
      cameraController.startImageStream(onLatestImageAvailable);
    } catch (e) {
      showHint.value = false;
      personDetect.value = false;
      isLowLight.value = false;
      boundingBoxes2([]);
    }
    // isInitialized.value = true;
  }

  void toggleFlash() async {
    if (isFlashOn.value) {
      await cameraController.setFlashMode(FlashMode.off);
      isFlashOn.value = !isFlashOn.value;
    } else {
      await cameraController.setFlashMode(FlashMode.torch);
      isFlashOn.value = !isFlashOn.value;
    }
  }

  void zoom(double scale) {
    isZooming.value = scale;
    cameraController.setZoomLevel(scale);
  }

  void onTapFocus(TapUpDetails details) async {
    try {
      final offset = details.localPosition;

      final cameraSize = cameraController.value.previewSize;
      if (cameraSize != null) {
        final normalizedX = offset.dx / cameraSize.width;
        final normalizedY = offset.dy / cameraSize.height;

        cameraController.setFocusPoint(
          Offset(normalizedX, normalizedY),
        );
      }
    } catch (e) {
      throw Exception("Failed to change onTapFocus: $e");
    }
  }

  void showFocus(Offset position) {
    focusPosition = position;
    showFocusIndicator.value = true;

    Future.delayed(const Duration(milliseconds: 500), () {
      showFocusIndicator.value = false;
    });
  }

  double calculateBrightness(CameraImage image) {
    try {
      final plane = image.planes[0];
      final pixels = plane.bytes;
      int totalLuminance = 0;

      for (int i = 0; i < pixels.length; i += 4) {
        final r = pixels[i];
        final g = pixels[i + 1];
        final b = pixels[i + 2];

        final luminance = (0.2126 * r + 0.7152 * g + 0.0722 * b).toInt();
        totalLuminance += luminance;
      }

      final avgLuminance = totalLuminance / (image.width * image.height);
      return avgLuminance / 255; // Normalize brightness to 0-1
    } catch (e) {
      isLowLight.value = false;
      throw Exception("Failed to calculate brightness: $e");
    }
  }

  Future<void> capturePhoto() async {
    final image = await cameraController.takePicture();

    print("Photo captured: ${image.path}");
  }

  /// ML
  RxString detectedObject = "Detecting...".obs;
  RxBool modelLoading = false.obs;
  RxBool predictingObjectDetection = false.obs;
  RxBool personDetect = false.obs;
  RxList<ResultObjectDetection>? detectedObjects = <ResultObjectDetection>[].obs;
  ModelObjectDetection? objectModel;

  Future loadModel() async {
    try {
      detectedObject.value = "Detecting...";
      String pathObjectDetectionModel = "assets/ml_model/yolo11n.torchscript";
      String pathObjectDetectionTxt = "assets/ml_model/labels.txt";
      final previewSize = cameraController.value.previewSize;
      objectModel = await PytorchLite.loadObjectDetectionModel(
        pathObjectDetectionModel,
        80, // length of assets/labels.txt
        previewSize?.width.toInt() ?? 640,
        previewSize?.height.toInt() ?? 640,
        labelPath: pathObjectDetectionTxt,
        modelLocation: ModelLocation.asset,
        objectDetectionModelType: ObjectDetectionModelType.yolov8,
      );

      detectedObject.value = "Model loaded successfully!";
      cameraController.startImageStream(onLatestImageAvailable);

      showHint.value = true;
      Timer(const Duration(seconds: 5), () {
        showHint.value = false;
        update();
      });
    } catch (e, st) {
      showHint.value = false;
      isLowLight.value = false;
      personDetect.value = false;
      boundingBoxes2([]);
      log('Error loading model: $e\n$st');
      detectedObject.value = "Failed to load model: $e";
    }
  }

  /// Stop the camera image stream
  void stopImageStream() {
    cameraController.stopImageStream();
  }

  /// Called whenever a new frame is available from the camera
  void onLatestImageAvailable(CameraImage cameraImage) async {
    try {
      final brightness = calculateBrightness(cameraImage);
      if (!showHint.value) {
        // await Future.delayed(Duration(milliseconds: 200));
        isLowLight.value = brightness < 0.05;
      }
      if (!isActive.value) {
        return;
      }

      await runObjectDetection(cameraImage);
    } catch (e, st) {
      showHint.value = false;
      personDetect.value = false;
      isLowLight.value = false;
      boundingBoxes2([]);
      log('Error onLatestImageAvailable model: $e\n$st');
    }
  }

  Future<void> runObjectDetection(CameraImage cameraImage) async {
    try {
      if (predictingObjectDetection.value) {
        return;
      }

      predictingObjectDetection.value = true;
      update();
      if (objectModel != null) {
        // Start the stopwatch
        // Stopwatch stopwatch = Stopwatch()..start();

        List<ResultObjectDetection> data = await objectModel!.getCameraImagePrediction(
          cameraImage,
          rotation: cameras.first.sensorOrientation,
          minimumScore: 0.3,
          iOUThreshold: 0.3,
        );
        Set<int> validIndices = {0, 13, 39, 40, 41, 56, 60, 67, 68, 69, 70, 72};
        detectedObjects?.value.clear();

        // Stop the stopwatch
        // stopwatch.stop();
        data.forEach((element) {
          if (validIndices.contains(element.classIndex)) {
            detectedObjects?.value.add(element);
          }
        });

        detectedObjects?.value = detectedObjects?.value.toSet().toList() ?? [];
        update(detectedObjects);
        boundingBoxes2(detectedObjects ?? []);
      }

      predictingObjectDetection.value = false;
    } catch (e, st) {
      boundingBoxes2([]);

      log('Error run Object Detection : $e\n$st');
      // AppSnackBar.showSnackBar(
      //   title: AppString().errorWord,
      //   message: 'Failed to detect object: $e',
      // );
    }
  }

  Widget boundingBoxes2(List<ResultObjectDetection>? results) {
    try {
      Size? previewSize = cameraController.value.previewSize;

      CameraViewSingleton.inputImageSize = previewSize ?? const Size(0, 0);

      Size screenSize = MediaQuery.of(Get.context!).size;
      CameraViewSingleton.screenSize = screenSize;
      try {
        CameraViewSingleton.ratio = cameraController.value.aspectRatio;
      } catch (e) {
        CameraViewSingleton.ratio = 1;
      }
      // print('CameraViewSingleton.ratio --- ${CameraViewSingleton.ratio}');
      if (results == null || results.isEmpty) {
        return const SizedBox();
      }
      return Stack(
        children: results.map((e) => BoxWidget(result: e)).toList(),
      );
    } catch (e, st) {
      print('boundingBoxes2 -- $e $st');
      return const SizedBox();
    }
  }

  ///
  @override
  void onClose() {
    super.onClose();
  }
}
