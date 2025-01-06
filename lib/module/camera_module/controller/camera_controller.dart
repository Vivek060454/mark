import 'package:camera/camera.dart';
import 'package:get/get.dart';

class CameraControllerX extends GetxController {
  late CameraController cameraController;
  late List<CameraDescription> cameras;

  var isInitialized = false.obs;
  var isFrontCamera = false.obs;
  var isFlashOn = false.obs;

  @override
  void onInit() {
    super.onInit();
    initializeCamera();
  }

  Future<void> initializeCamera() async {
    cameras = await availableCameras();
    print('cameras --- ${cameras}');

    cameraController = CameraController(
      cameras[0], // Start with the back camera
      ResolutionPreset.high,
    );
    await cameraController.initialize();
    isInitialized.value = true;
  }

  void switchCamera() async {
    isFrontCamera.value = !isFrontCamera.value;
    int cameraIndex = isFrontCamera.value ? 1 : 0;

    cameraController = CameraController(
      cameras[cameraIndex],
      ResolutionPreset.high,
    );
    await cameraController.initialize();
    isInitialized.value = true;
  }

  void toggleFlash() {
    isFlashOn.value = !isFlashOn.value;
    cameraController.setFlashMode(
      isFlashOn.value ? FlashMode.torch : FlashMode.off,
    );
  }

  Future<void> takePicture() async {
    if (!cameraController.value.isInitialized) return;

    try {
      final image = await cameraController.takePicture();
      print('Picture saved to ${image.path}');
      // Handle image (e.g., save or display it)
    } catch (e) {
      print('Error taking picture: $e');
    }
  }

  @override
  void onClose() {
    cameraController.dispose();
    super.onClose();
  }
}
