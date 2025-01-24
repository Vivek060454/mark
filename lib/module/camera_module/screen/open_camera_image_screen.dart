import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/home/controller/home_controller.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/loading_widget.dart';

import '../../../utils/navigation/navigation.dart';

class OpenCameraImageScreen extends StatefulWidget {
  final String imagePath;
  final int? index;
  final bool? uploadOnTheGo;
  final int checkRoutes;

  const OpenCameraImageScreen(
      {super.key,
      required this.imagePath,
      this.index,
      this.uploadOnTheGo,
      this.checkRoutes = 1});

  @override
  State<OpenCameraImageScreen> createState() => _OpenCameraImageScreenState();
}

class _OpenCameraImageScreenState extends State<OpenCameraImageScreen> {
  final MitController mitController = Get.find();
  final BottomNavController bottomNavController = Get.find();
  bool loading = false;
  final HomeController homeController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    turnOffLoading();
  }

  turnOffLoading() async {
    setState(() => loading = true);
    await Future.delayed(const Duration(milliseconds: 300));
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                widget.imagePath.isNotEmpty
                    ? Flexible(
                        child: Image.file(File(widget.imagePath)),
                      )
                    : const Text('No image selected'),
                const SizedBox(height: 20),
                loading
                    ? const SizedBox()
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: Icon(
                              Icons.close,
                              color: AppColors.white,
                              size: 40,
                            ),
                          ),
                          Obx(
                            () => mitController.compressing.value
                                ? loadingWidget()
                                : IconButton(
                                    onPressed: () async {
                                      if (widget.index != null) {
                                        File? compressed1File = await mitController
                                            .testCompressAndGetFile(
                                                File(widget.imagePath),
                                                '${mitController.directoryPath.value}/${DateTime.now().millisecondsSinceEpoch}.${widget.imagePath.split('.').last}');
                                        // Map<String, dynamic> a = <String, dynamic>{'file': File(widget.imagePath)};
                                        mitController
                                            .argDataList[widget.index ?? 0]
                                            .value
                                            .add(compressed1File?.path ??
                                                widget.imagePath);
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                        Get.forceAppUpdate();
                                      } else if (widget.uploadOnTheGo == true) {
                                        File? compressed1File = await mitController
                                            .testCompressAndGetFile(
                                                File(widget.imagePath),
                                                '${mitController.directoryPath.value}/${DateTime.now().millisecondsSinceEpoch}.${widget.imagePath.split('.').last}');
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                        Get.forceAppUpdate();
                                        mitController.uploadImageAsPost(
                                            image: compressed1File);
                                      } else {
                                        File? compressed1File = await mitController
                                            .testCompressAndGetFile(
                                                File(widget.imagePath),
                                                '${mitController.directoryPath.value}/${DateTime.now().millisecondsSinceEpoch}.${widget.imagePath.split('.').last}');

                                        homeController.mediaFiles.add(
                                            XFile(compressed1File?.path ?? ''));

                                        if (widget.checkRoutes == 2) {
                                          Get.toNamed(
                                              Routes.createPostBottomSheet);
                                        } else {
                                          bottomNavController.pageController
                                              .animateToPage(
                                            1,
                                            duration: const Duration(
                                                milliseconds: 400),
                                            curve: Curves.easeInOut,
                                          );
                                        }
                                      }
                                    },
                                    icon: Icon(
                                      Icons.done,
                                      color: AppColors.white,
                                      size: 40,
                                    ),
                                  ),
                          ),
                        ],
                      )
              ],
            ),
          ),
          loading ? loadingWidget() : const SizedBox()
        ],
      ),
    );
  }
}
