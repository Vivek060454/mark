import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/qr_scanner_screen.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../../../helper/shared_preference.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/navigation/navigation.dart';

class MitFirstScreen extends StatefulWidget {
  const MitFirstScreen({super.key});

  @override
  State<MitFirstScreen> createState() => _MitFirstScreenState();
}

class _MitFirstScreenState extends State<MitFirstScreen> {
  final ImagePicker _picker = ImagePicker();
  final MitController mitController = Get.put(MitController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    mitController.getRole();
  }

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
                      if (await _requestCameraPermission(context)) {
                        Get.to(QRScannerScreen());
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
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/scan.png',
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "Join a Team: To Participate",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 20),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "Ask your Route Leader to share QR code available in the 'My Profile' section.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                            ],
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/upload.png',
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "Upload a Pic: On the GO",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 20),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "Spotted a great execution? Share it with everyone!",
                                textAlign: TextAlign.center,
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
    try {
      if (await Permission.photos.request().isGranted) {
        return true;
      }

      if (await Permission.photos.status.isPermanentlyDenied) {
        await openAppSettings();
        return false;
      }

      if (await Permission.photos.request().isDenied) {
        _showPermissionDeniedDialog(context, 'Gallery');
        return false;
      }

      return false;
    } catch (e, st) {
      log('requestGalleryPermission error', error: e, stackTrace: st);
      return false;
    }

    try {
      // For Android 13 and above
      if (await Permission.storage.status == PermissionStatus.granted) {
        return true;
      }

      // Request permissions
      Map<Permission, PermissionStatus> statuses = await [
        Permission.storage,
        Permission.photos,
        // Permission.videos,
      ].request();

      // Check if all required permissions are granted
      bool allGranted = statuses.values.every((status) => status.isGranted);

      if (allGranted) {
        return true;
      } else {
        // Check which permission was denied
        String deniedPermission = "";
        if (statuses[Permission.storage] == PermissionStatus.denied) {
          deniedPermission = "Storage";
        } else if (statuses[Permission.photos] == PermissionStatus.denied) {
          deniedPermission = "Photos";
        } else if (statuses[Permission.videos] == PermissionStatus.denied) {
          deniedPermission = "Videos";
        }

        _showPermissionDeniedDialog(context, deniedPermission);
        return false;
      }
    } catch (e, st) {
      log('requestGalleryPermission error', error: e, stackTrace: st);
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
