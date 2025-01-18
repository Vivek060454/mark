import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:mark_app/module/mit/screen/qr_scanner_screen.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../../../helper/shared_preference.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/navigation/navigation.dart';

class MitFirstScreen extends StatelessWidget {
  MitFirstScreen({super.key});

  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.orangeColor),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  Image.asset(
                    'assets/icons/map.png',
                  ),
                  const SizedBox(width: 4),
                  const AppText(
                    text: "AFR",
                    fontSize: 18,
                    fontFamily: AppString.tcccFontFamilyName,
                  ),
                ],
              ),
            ),
            const Spacer(),
            Badge.count(
              count: 1,
              child: CircleAvatar(
                backgroundColor: AppColors.orangeColor.withOpacity(0.5),
                child: const Icon(Icons.person),
                // Replace with actual image asset
                radius: 20,
              ),
            ),
          ],
        ),
      ),

      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: const TextSpan(
                text: "Lorem ipsum dolor sit amet, ",
                style: TextStyle(color: Colors.black, fontSize: 27),
                children: [
                  TextSpan(
                    text: "consectetur adipiscing",
                    style: TextStyle(color: AppColors.redColor, fontSize: 27),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () async {
                      // showDialog(
                      //   context: context,
                      //   builder: (BuildContext context) {
                      //     return const Center(
                      //       child: QRCodePopup(),
                      //     );
                      //   },
                      // );
                      if (await _requestCameraPermission(context)) {
                        Get.toNamed(Routes.qrScannerScreen);
                      }
                    },
                    child: SizedBox(
                      height: MediaQuery.sizeOf(context).height / 4,
                      child: Card(
                        color: AppColors.redColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Expanded(
                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/icons/scan.png',
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  textAlign: TextAlign.center,
                                  "Join a Team: To Participate",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 20),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  textAlign: TextAlign.center,
                                  "Ask your Route Leader to share QR code available in the 'My Profile' section.",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () async {
                      if (await _requestGalleryPermission(context)) {
                        final XFile? image = await _picker.pickImage(
                          source: ImageSource.gallery,
                        );
                        if (image != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Image Selected'),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('No Image Selected'),
                            ),
                          );
                        }
                      }
                    },
                    child: SizedBox(
                      height: MediaQuery.sizeOf(context).height / 4,
                      child: Card(
                        color: AppColors.tealColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/icons/upload.png',
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                textAlign: TextAlign.center,
                                "Upload a Pic: On the GO",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 20),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                textAlign: TextAlign.center,
                                "Spotted a great execution? Share it with everyone!",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                            ],
                          ),
                        ),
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

  Future<bool> _requestCameraPermission(BuildContext context) async {
    final status = await Permission.camera.request();
    if (status.isGranted) {
      return true;
    } else {
      _showPermissionDeniedDialog(context, "Camera");
      return false;
    }
  }

  Future<bool> _requestGalleryPermission(BuildContext context) async {
    final status = await Permission.photos.request();
    if (status.isGranted) {
      return true;
    } else {
      _showPermissionDeniedDialog(context, "Gallery");
      return false;
    }
  }

  void _showPermissionDeniedDialog(BuildContext context, String permission) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("$permission Permission Denied"),
        content: Text(
          "This app requires $permission access to perform this action. Please grant the permission from settings.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: const Text("Open Settings"),
          ),
        ],
      ),
    );
  }
}

class QRCodePopup extends StatelessWidget {
  const QRCodePopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(8),
                ),
                child:
                    // const Center(
                    //   child: Icon(
                    //     Icons.qr_code,
                    //     color: Colors.white,
                    //     size: 170,
                    //   ), // Replace with your QR code widget or image
                    // ),
                    Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: QrImageView(
                    foregroundColor: Colors.white,
                    data: (AppSharedPreference.getUserId ?? 0).toString(),
                    version: QrVersions.auto,
                  ),
                )),
            const SizedBox(height: 16),
            const Text(
              "Scan to join a team",
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
