import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/camera_module/controller/camera_controller.dart';

class OpenCameraScreen extends StatelessWidget {
  final CameraControllerX cameraController = Get.put(CameraControllerX());

  OpenCameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
            () =>
        cameraController.isInitialized.value
            ? Stack(
          children: [
            SizedBox(
              height: MediaQuery
                  .of(context)
                  .size
                  .height,
              child: CameraPreview(cameraController.cameraController),
            ),
            Positioned(
              bottom: 40,
              right: MediaQuery
                  .of(context)
                  .size
                  .width / 5.2,
              child: Row(
                children: [
                  Container(
                    height: 46,
                    width: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF9092FF),
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: IconButton(
                      icon: Icon(
                        cameraController.isFlashOn.value ? Icons.flash_on : Icons.flash_off,
                        size: 25,
                        color: Colors.white,
                      ),
                      onPressed: cameraController.toggleFlash,
                    ),
                  ),
                  const SizedBox(width: 40),
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFF9092FF),
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.camera_alt,
                        size: 32,
                        color: Colors.white,
                      ),
                      onPressed: () {

                      },
                    ),
                  ),
                  const SizedBox(width: 40),
                  Container(
                    height: 46,
                    width: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF9092FF),
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.switch_camera,
                        size: 25,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        // cameraController.switchCamera();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        )
            : Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
