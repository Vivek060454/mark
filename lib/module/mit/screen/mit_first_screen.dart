import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/camera_module/screen/face_detect_camera_screen.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/qr_scanner_screen.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../../../helper/shared_preference.dart';
import '../../../utils/app_colors.dart';
import '../../home/controller/home_controller.dart';
import '../../home/widget/menu_option_widget.dart';

class MitFirstScreen extends StatefulWidget {
  const MitFirstScreen({super.key});

  @override
  State<MitFirstScreen> createState() => _MitFirstScreenState();
}

class _MitFirstScreenState extends State<MitFirstScreen> {
  final ImagePicker _picker = ImagePicker();
  final MitController mitController = Get.find();
  final HomeController homeController = Get.find();
  final BottomNavController bottomNavController = Get.find();

  @override
  void initState() {
    super.initState();
    mitController.getRole();
  }

  @override
  Widget build(BuildContext context) {
    final double cardHeight = MediaQuery.sizeOf(context).height * 0.32;
    final double cardWidth = MediaQuery.sizeOf(context).width / 1.17;

    return Scaffold(
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      //   title: Row(
      //     children: [
      //       Container(
      //         decoration: BoxDecoration(
      //           border: Border.all(color: AppColors.orangeColor),
      //           borderRadius: BorderRadius.circular(8),
      //         ),
      //         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      //         child: Row(
      //           children: [
      //             Image.asset(
      //               'assets/icons/map.png',
      //             ),
      //             const SizedBox(width: 4),
      //             const AppText(
      //               text: "AFR",
      //               fontSize: 16, // Reduced by 2px
      //               fontFamily: AppString.tcccFontFamilyName,
      //             ),
      //           ],
      //         ),
      //       ),
      //       const Spacer(),
      //       Badge.count(
      //         count: 1,
      //         child: CircleAvatar(
      //           backgroundColor: AppColors.orangeColor.withOpacity(0.5),
      //           child: const Icon(Icons.person),
      //           radius: 20,
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            leadingWidth: MediaQuery.of(context).size.width * 0.3,
            leading:
                // (AppSharedPreference.getOuShortName == null ||
                //         AppSharedPreference.getOuShortName == "")
                //     ? Container()
                //     : Container(
                //         margin: const EdgeInsets.symmetric(
                //             horizontal: 8, vertical: 4),
                //         padding: const EdgeInsets.all(8),
                //         decoration: BoxDecoration(
                //             border: Border.all(color: AppColors.markColor),
                //             borderRadius: BorderRadius.circular(6)),
                //         child: Row(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           children: [
                //             Center(
                //               child: ClipRRect(
                //                 borderRadius: BorderRadius.circular(130.dp),
                //                 child: Image.file(
                //                   File(AppSharedPreference.getOfflineOuImage ??
                //                       ''),
                //                   height: 19.dp,
                //                   width: 19.dp,
                //                   errorBuilder: (context, error, stackTrace) =>
                //                       squareNetworkCacheImgWidget(
                //                     imageUrl:
                //                         AppSharedPreference.getOnlineOuImage ??
                //                             '',
                //                     height: 22.dp,
                //                     width: 22.dp,
                //                   ),
                //                 ),
                //               ),
                //             ),
                //             // SizedBox(
                //             //   width: 6.dp,
                //             // ),
                //             AppText(
                //               text: AppSharedPreference.getOuShortName ?? '',
                //               fontWeight: FontWeight.w600,
                //               fontSize: 12.dp,
                //               color: AppColors.black,
                //             )
                //           ],
                //         ),
                //       ),
                // )
                Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                    fontWeight: FontWeight.w400,
                    text: 'Adventure, ',
                    color: Colors.black,
                    fontSize: 17.dp,
                    // Reduced by 2px
                    fontFamily: AppString.tcccFontFamilyName),
                AppText(
                    fontWeight: FontWeight.w400,
                    text: 'begins now.',
                    color: AppColors.redColor,
                    fontSize: 17.dp,
                    // Reduced by 2px
                    fontFamily: AppString.tcccFontFamilyName),
              ],
            ),
          ),
        ),
      ),

      backgroundColor: Colors.white,
      body: Obx(
        () => mitController.isSubmitLoading.value
            ? loadingWidget()
            : Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(
                      thickness: 0.5,
                    ),
                    SizedBox(height: 24.dp),
                    SizedBox(
                      height: cardHeight * 1.8,
                      // Increased height to accommodate overlapping
                      child: Stack(
                        children: [
                          // First Card (Orange) - Top Left
                          Positioned(
                            top: 0,
                            left: 0,
                            child: GestureDetector(
                              onTap: () async {
                                Get.to(() => const FaceDetectCameraScreen(
                                      uploadOnTheGo: true,
                                    ));
                              },
                              child: SizedBox(
                                height: cardHeight,
                                width: cardWidth,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Card(
                                        clipBehavior: Clip.hardEdge,
                                        color: const Color(
                                            0xFFFF8C00), // Orange color
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(5),
                                              topRight: Radius.circular(36),
                                              bottomRight: Radius.circular(36),
                                              bottomLeft: Radius.circular(26)),
                                        ),
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Positioned(
                                              bottom: -10,
                                              left: 0,
                                              child: Image.asset(
                                                'assets/icons/upload_ellipse.png',
                                                fit: BoxFit.contain,
                                                height: 90,
                                                width: 90,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(24.0),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Image.asset(
                                                    'assets/icons/upload.png',
                                                    fit: BoxFit.contain,
                                                    height: 50,
                                                    width: 50,
                                                  ),
                                                  // const SizedBox(height: 16),
                                                  // const AppText(
                                                  //   fontFamily:
                                                  //       AppString.tcccFontFamilyName,
                                                  //   text: "Upload a Pic",
                                                  //   color: Colors.white,
                                                  //   fontSize: 24,
                                                  //   fontWeight: FontWeight.w600,
                                                  // ),
                                                  // const AppText(
                                                  //   text: "On The GO",
                                                  //   color: Colors.white,
                                                  //   fontSize: 20,
                                                  //   fontWeight: FontWeight.w400,
                                                  // ),
                                                  const SizedBox(height: 16),
                                                  const AppText(
                                                    text:
                                                        "Spotted a great execution? Share it with everyone!",
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 2.w),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        AppText(
                                          text: 'Upload a Pic',
                                          fontSize: 15.dp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily:
                                              AppString.tcccFontFamilyName,
                                        ),
                                        AppText(
                                          text: 'On The Go',
                                          fontSize: 12.dp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        SvgPicture.asset(IconsAsset.arrowDown),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Second Card (Red) - Bottom Right
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () async {
                                if (await _requestCameraPermission(context)) {
                                  Get.to(const QRScannerScreen());
                                }
                              },
                              child: SizedBox(
                                height: cardHeight,
                                width: cardWidth,
                                child: Row(
                                  children: [
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(IconsAsset.arrowUp),
                                        AppText(
                                          text: 'Join a Team',
                                          fontSize: 15.dp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily:
                                              AppString.tcccFontFamilyName,
                                        ),
                                        AppText(
                                          text: 'To Participate',
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12.dp,
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 2.w),
                                    Expanded(
                                      child: Card(
                                        clipBehavior: Clip.hardEdge,
                                        color: AppColors.redColor,
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(56),
                                              topRight: Radius.circular(30),
                                              bottomRight: Radius.circular(6),
                                              bottomLeft: Radius.circular(69)),
                                        ),
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Positioned(
                                              top: -10,
                                              right: 0,
                                              child: Image.asset(
                                                'assets/icons/scan_ellipse.png',
                                                fit: BoxFit.contain,
                                                height: 90,
                                                width: 90,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(24.0),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  // Image.asset(
                                                  //   'assets/icons/scan.png',
                                                  //   fit: BoxFit.contain,
                                                  //   height: 50,
                                                  //   width: 50,
                                                  // ),
                                                  // const SizedBox(height: 16),
                                                  // const AppText(
                                                  //   fontFamily:
                                                  //       AppString.tcccFontFamilyName,
                                                  //   text: "Join a Team",
                                                  //   color: Colors.white,
                                                  //   fontSize: 24,
                                                  //   fontWeight: FontWeight.w600,
                                                  // ),
                                                  // const AppText(
                                                  //   text: "To Participate",
                                                  //   color: Colors.white,
                                                  //   fontSize: 20,
                                                  //   fontWeight: FontWeight.w400,
                                                  // ),
                                                  const SizedBox(height: 16),
                                                  const AppText(
                                                    text:
                                                        'Ask your Route Leader to share QR code available in the "My Profile" section.',
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                  const SizedBox(height: 16),

                                                  Image.asset(
                                                    'assets/icons/scan.png',
                                                    fit: BoxFit.contain,
                                                    height: 50,
                                                    width: 50,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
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
