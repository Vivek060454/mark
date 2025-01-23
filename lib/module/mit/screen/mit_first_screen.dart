import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/qr_scanner_screen.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../../../helper/shared_preference.dart';
import '../../../model/ou_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../utils/navigation/navigation.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';
import '../../home/controller/home_controller.dart';
import '../../home/widget/home_summary_detail_widget.dart';
import '../../home/widget/menu_option_widget.dart';

class MitFirstScreen extends StatefulWidget {
  const MitFirstScreen({super.key});

  @override
  State<MitFirstScreen> createState() => _MitFirstScreenState();
}

class _MitFirstScreenState extends State<MitFirstScreen> {
  final ImagePicker _picker = ImagePicker();
  final MitController mitController = Get.put(MitController());
  final HomeController homeController = Get.put(HomeController());
  final BottomNavController bottomNavController =
      Get.put(BottomNavController());

  @override
  void initState() {
    super.initState();
    mitController.getRole();
  }

  @override
  Widget build(BuildContext context) {
    final double cardHeight = MediaQuery.of(context).size.height * 0.25;
    final double cardWidth = MediaQuery.of(context).size.width;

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
              leadingWidth: homeController.currentHeight.value ==
                      MediaQuery.of(context).size.height * 0.88
                  ? MediaQuery.of(context).size.width * 0.15
                  : MediaQuery.of(context).size.width * 0.31,
              title: homeController.currentHeight.value ==
                      MediaQuery.of(context).size.height * 0.88
                  ? const Center(
                      child: HomeScoreCardDetail(
                      animatedContainer: true,
                    ))
                  : Container(),
              leading: homeController.currentHeight.value ==
                      MediaQuery.of(context).size.height * 0.88
                  ? MyRippleEffectWidget(
                      onTap: () {
                        Get.toNamed(Routes.postGalleryScreen);
                        // _showCreatePostBottomSheet(context);
                      },
                      child: IconWidget(
                        padding: const EdgeInsets.all(4),
                        image: IconsAsset.editCircle,
                        height: 24.dp,
                        width: 24.dp,
                      ),
                    )
                  : (AppSharedPreference.getOuShortName == null ||
                          AppSharedPreference.getOuShortName == "")
                      ? Container()
                      : Obx(() => homeController.isOuLoading.value
                          ? const SizedBox()
                          : Container(
                              width: MediaQuery.of(context).size.width * 0.31,
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 2, vertical: 4),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.markColor),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<OuList>(
                                  isExpanded: true,
                                  value: homeController
                                          .selectedOu.value.isNotEmpty
                                      ? homeController.ouModel.value.data
                                          ?.firstWhere(
                                          (ou) =>
                                              ou.acronyms ==
                                              homeController.selectedOu.value,
                                          orElse: () => OuList(),
                                        )
                                      : null,
                                  hint: AppText(
                                    text: AppSharedPreference.getOuShortName ??
                                        '',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.dp,
                                    color: AppColors.black,
                                  ),
                                  icon: const Icon(Icons.arrow_drop_down),
                                  onChanged: (OuList? newValue) {
                                    homeController.selectedOu.value =
                                        newValue?.acronyms ?? "";
                                    if (newValue != null) {
                                      homeController.getScoreCardController(
                                          newValue.id ?? 0);
                                      // homeController.getOuApi(); // Call the API with the selected OU if necessary
                                    }
                                  },
                                  items: homeController.ouModel.value.data
                                          ?.map<DropdownMenuItem<OuList>>(
                                              (OuList ou) {
                                        return DropdownMenuItem<OuList>(
                                          value: ou,
                                          child: Row(
                                            children: [
                                              Center(
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          130.dp),
                                                  child:
                                                      squareNetworkCacheImgWidget(
                                                    imageUrl: ou.image ?? '',
                                                    height: 16.dp,
                                                    width: 16.dp,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 4.dp),
                                              AppText(
                                                text: ou.acronyms ?? '',
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12.dp,
                                                color: AppColors.black,
                                              ),
                                            ],
                                          ),
                                        );
                                      }).toList() ??
                                      [], // Provide an empty list if data is null
                                ),
                              ),
                            ))),
        ),
      ),

      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(thickness: 0.5),
            RichText(
              text: const TextSpan(
                text: "Lorem ipsum dolor sit amet, ",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 25, // Reduced by 2px
                    fontFamily: AppString.tcccFontFamilyName),
                children: [
                  TextSpan(
                    text: "consectetur adipiscing",
                    style: TextStyle(
                        color: AppColors.redColor,
                        fontSize: 25, // Reduced by 2px
                        fontFamily: AppString.tcccFontFamilyName),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Column(
              children: [
                GestureDetector(
                  onTap: () async {
                    if (await _requestCameraPermission(context)) {
                      Get.to(const QRScannerScreen());
                    }
                  },
                  child: SizedBox(
                    height: cardHeight,
                    width: cardWidth,
                    child: Card(
                      clipBehavior: Clip.hardEdge,
                      // Ensures the content stays within the card
                      color: AppColors.redColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.hardEdge,
                        // Ensures the content stays within the card
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8.0, vertical: 8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/icons/scan.png',
                                  fit: BoxFit.contain,
                                  height: 50,
                                  width: 50,
                                ),
                                const SizedBox(height: 16),
                                const AppText(
                                  fontFamily: AppString.tcccFontFamilyName,
                                  text: "Join a Team: To Participate",
                                  textAlign: TextAlign.center,
                                  color: Colors.white,
                                  fontSize: 18,
                                  // Reduced by 2px
                                  fontWeight: FontWeight.w400,
                                ),
                                const SizedBox(height: 4),
                                AppText(
                                  text:
                                      'Ask your Route Leader to share QR code \n available in the "My Profile" section.',
                                  textAlign: TextAlign.center,
                                  color: Colors.white,
                                  fontSize: 14,
                                  // Reduced by 2px
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            // Adjust as needed to align it to the top
                            left: 0,
                            // Adjust as needed to align it to the right
                            child: Image.asset(
                              'assets/icons/scan_ellipse.png',
                              fit: BoxFit.cover,
                              height: 64,
                              width: 64,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () async {
                    if (await _requestCameraPermission(context)) {
                      final XFile? image = await _picker.pickImage(
                        source: ImageSource.camera,
                      );
                      if (image != null) {
                        mitController
                            .uploadImageAsPost(image: File(image.path))
                            .then(
                          (value) {
                            if (value) {
                              bottomNavController.pageController =
                                  PageController(initialPage: 2);
                            }
                          },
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
                    height: cardHeight,
                    width: cardWidth,
                    child: Card(
                      clipBehavior: Clip.hardEdge,
                      // Ensures the content stays within the card
                      color: AppColors.tealColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.hardEdge,
                        // Ensures the content stays within the card
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8.0, vertical: 8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/icons/upload.png',
                                  fit: BoxFit.contain,
                                  height: 50,
                                  width: 50,
                                ),
                                const SizedBox(height: 16),
                                const AppText(
                                  fontFamily: AppString.tcccFontFamilyName,
                                  text: "Upload a Pic: On the GO",
                                  textAlign: TextAlign.center,
                                  color: Colors.white,
                                  fontSize: 18,
                                  // Reduced by 2px
                                  fontWeight: FontWeight.w400,
                                ),
                                const SizedBox(height: 4),
                                const AppText(
                                  text:
                                      "Spotted a great execution? \n Share it with everyone!",
                                  textAlign: TextAlign.center,
                                  color: Colors.white,
                                  fontSize: 14,
                                  // Reduced by 2px
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: 0,
                            // Adjust as needed to align it to the top
                            right: 0,
                            // Adjust as needed to align it to the right
                            child: Image.asset(
                              'assets/icons/upload_ellipse.png',
                              fit: BoxFit.cover,
                              height: 64,
                              width: 64,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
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
