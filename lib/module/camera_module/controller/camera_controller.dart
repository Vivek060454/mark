import 'dart:async';
import 'dart:developer';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:pytorch_lite/pytorch_lite.dart';

class CameraControllerX extends GetxController {
  RxBool showHint = false.obs;

  late CameraController cameraController;
  var isFlashOn = false.obs;
  var isZooming = 1.0.obs;
  late List<CameraDescription> cameras;
  var isActive = true.obs;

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
      throw Exception("No back camera found");
    } else {
      cameraController = CameraController(
        backCamera,
        ResolutionPreset.high,
      );
      await cameraController.initialize().then((_) {
        update();
      });
    }
  }

  var isFrontCamera = false.obs;

  void switchCamera() async {
    isFrontCamera.value = !isFrontCamera.value;
    int cameraIndex = isFrontCamera.value ? 1 : 0;

    cameraController = CameraController(
      cameras[cameraIndex],
      ResolutionPreset.high,
    );
    await cameraController.initialize();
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

      objectModel = await PytorchLite.loadObjectDetectionModel(
        pathObjectDetectionModel,
        80,
        640,
        640,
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
      log('Error loading model: $e\n$st');

      detectedObject.value = "Failed to load model: $e";
    }
  }

  /// Start the camera image stream
  void startImageStream() {
    cameraController.startImageStream((CameraImage cameraImage) {
      onLatestImageAvailable(cameraImage);
    });
  }

  /// Stop the camera image stream
  void stopImageStream() {
    cameraController.stopImageStream();
  }

  /// Called whenever a new frame is available from the camera
  void onLatestImageAvailable(CameraImage cameraImage) async {
    if (!isActive.value) {
      return;
    }

    await runObjectDetection(cameraImage);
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
        Stopwatch stopwatch = Stopwatch()..start();

        List<ResultObjectDetection> data = await objectModel!.getCameraImagePrediction(
          cameraImage,
          rotation: cameras.first.sensorOrientation,
          minimumScore: 0.3,
          iOUThreshold: 0.3,
        );

        // Stop the stopwatch
        stopwatch.stop();
        detectedObjects?.value = data;
        update(detectedObjects);
      }

      predictingObjectDetection.value = false;
    } catch (e, st) {
      log('Error run Object Detection : $e\n$st');
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: 'Failed to detect object: $e',
        backgroundColor: Colors.green.withOpacity(0.7),
      );
    }
  }

  ///
  @override
  void onClose() {
    super.onClose();
  }
}
