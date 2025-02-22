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
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../../../helper/shared_preference.dart';
import '../../../utils/app_colors.dart';
import '../../home/controller/home_controller.dart';
import '../../home/widget/menu_option_widget.dart';

class MitFirstScreen extends StatefulWidget {
  const MitFirstScreen({Key? key}) : super(key: key);

  @override
  _MitFirstScreenState createState() => _MitFirstScreenState();
}

class _MitFirstScreenState extends State<MitFirstScreen>
    with SingleTickerProviderStateMixin {
  final ImagePicker _picker = ImagePicker();
  final MitController mitController = Get.find();
  final HomeController homeController = Get.find();
  final BottomNavController bottomNavController = Get.find();
  late Animation<double> _scaleAnimation;

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    mitController.getRole();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.fastOutSlowIn,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.bounceInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double cardHeight = MediaQuery.of(context).size.height / 2.9;
    final double cardWidth = MediaQuery.of(context).size.width / 1.17;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            leadingWidth: MediaQuery.of(context).size.width * 0.8,
            leading: SizedBox(
              width: MediaQuery.sizeOf(context).width,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AppText(
                      fontWeight: FontWeight.w400,
                      text: AppString().adventure,
                      color: Colors.black,
                      overflow: TextOverflow.ellipsis,
                      fontSize: 17.dp,
                      fontFamily: AppString.tcccFontFamilyName),
                  AppText(
                      fontWeight: FontWeight.w400,
                      text: AppString().beginsNow,
                      color: AppColors.redColor,
                      fontSize: 17.dp,
                      fontFamily: AppString.tcccFontFamilyName),
                ],
              ),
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
                    const Divider(thickness: 0.5),
                    SizedBox(height: 24.dp),
                    SizedBox(
                      height: cardHeight * 1.8,
                      child: AnimatedBuilder(
                        animation: _animation,
                        builder: (context, child) {
                          bool isUploadOnTop = _animation.value < 0.5;
                          return Stack(
                            children: isUploadOnTop
                                ? [
                                    Positioned(
                                      top: 0,
                                      left: 0,
                                      child: Transform(
                                        transform: Matrix4.identity()
                                          ..translate(
                                            0.0,
                                            _animation.value * 10.0,
                                            _animation.value *
                                                -100.0, // Z-index animation
                                          ),
                                        child: _buildUploadCard(cardHeight,
                                            cardWidth, isUploadOnTop),
                                      ),
                                    ),
                                    // Second Card (Join Team)
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Transform(
                                        transform: Matrix4.identity()
                                          ..translate(
                                            0.0,
                                            -_animation.value * 10.0,
                                            (1 - _animation.value) *
                                                -100.0, // Z-index animation
                                          ),
                                        child: _buildJoinTeamCard(cardHeight,
                                            cardWidth, isUploadOnTop),
                                      ),
                                    ),
                                  ]
                                : [
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Transform(
                                        transform: Matrix4.identity()
                                          ..translate(
                                            0.0,
                                            -_animation.value * 10.0,
                                            (1 - _animation.value) *
                                                -100.0, // Z-index animation
                                          ),
                                        child: _buildJoinTeamCard(cardHeight,
                                            cardWidth, isUploadOnTop),
                                      ),
                                    ),
                                    Positioned(
                                      top: 0,
                                      left: 0,
                                      child: Transform(
                                        transform: Matrix4.identity()
                                          ..translate(
                                            0.0,
                                            _animation.value * 10.0,
                                            _animation.value *
                                                -100.0, // Z-index animation
                                          ),
                                        child: _buildUploadCard(cardHeight,
                                            cardWidth, isUploadOnTop),
                                      ),
                                    ),
                                  ],
                          );
                        },
                      ),

                      // AnimatedBuilder(
                      //   animation: _animation,
                      //   builder: (context, child) {
                      //     return Stack(
                      //       children: [
                      //         // First Card (Upload)
                      //         Positioned(
                      //           top: 0,
                      //           left: 0,
                      //           child: Transform(
                      //             transform: Matrix4.identity()
                      //               ..translate(
                      //                 0.0,
                      //                 _animation.value * 10.0,
                      //                 _animation.value * -100.0, // Z-index animation
                      //               ),
                      //             child: _buildUploadCard(cardHeight, cardWidth),
                      //           ),
                      //         ),
                      //         // Second Card (Join Team)
                      //         Positioned(
                      //           bottom: 0,
                      //           right: 0,
                      //           child: Transform(
                      //             transform: Matrix4.identity()
                      //               ..translate(
                      //                 0.0,
                      //                 -_animation.value * 10.0,
                      //                 (1 - _animation.value) * -100.0, // Z-index animation
                      //               ),
                      //             child: _buildJoinTeamCard(cardHeight, cardWidth),
                      //           ),
                      //         ),
                      //       ],
                      //     );
                      //   },
                      // ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildUploadCard(
      double cardHeight, double cardWidth, bool isUploadOnTop) {
    return GestureDetector(
      onTap: () async {
        Get.to(() => const FaceDetectCameraScreen(uploadOnTheGo: true));
      },
      child: SizedBox(
        height: cardHeight,
        width: cardWidth,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Card(
                clipBehavior: Clip.hardEdge,
                color: const Color(0xFFFF8C00),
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
                    const Positioned(bottom: -10, left: 0, child: SizedBox()
                        // Image.asset(
                        //   'assets/icons/upload_ellipse.png',
                        //   fit: BoxFit.contain,
                        //   height: 90,
                        //   width: 90,
                        // ),
                        ),
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            'assets/icons/upload.png',
                            fit: BoxFit.contain,
                            height: 50,
                            width: 50,
                          ),
                          const SizedBox(height: 16),
                          AppText(
                            text: AppString().spottedGreatExecution,
                            color: Colors.white,
                            fontSize: 14.dp,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 18.0, top: 32.dp),
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width / 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppText(
                      text: AppString().uploadAPic,
                      fontSize: 14.dp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppString.tcccFontFamilyName,
                    ),
                    AppText(
                      text: AppString().onTheGo,
                      fontSize: 11.dp,
                      fontWeight: FontWeight.w400,
                    ),
                    const SizedBox(height: 4),
                    Transform.scale(
                        scale: isUploadOnTop ? _scaleAnimation.value : 0.7,
                        child: SvgPicture.asset(IconsAsset.arrowDown)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJoinTeamCard(
      double cardHeight, double cardWidth, bool isUploadOnTop) {
    return GestureDetector(
      onTap: () async {
        // if (await _requestCameraPermission(context)) {
        Get.to(const QRScannerScreen());
        // }
      },
      child: SizedBox(
        height: cardHeight,
        width: cardWidth,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(right: 18.0, bottom: 32.dp),
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width / 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Transform.scale(
                        scale: isUploadOnTop ? 0.7 : _scaleAnimation.value,
                        child: SvgPicture.asset(IconsAsset.arrowUp)),
                    const SizedBox(height: 4),
                    AppText(
                      text: AppString().joinTeam,
                      fontSize: 14.dp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppString.tcccFontFamilyName,
                    ),
                    AppText(
                      text: AppString().toParticipate,
                      fontWeight: FontWeight.w400,
                      fontSize: 11.dp,
                    ),
                  ],
                ),
              ),
            ),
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
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const SizedBox(height: 16),
                          Wrap(
                            alignment: WrapAlignment.end,
                            children: [
                              AppText(
                                text: AppString().askYourRouteLeader,
                                color: Colors.white,
                                fontSize: 12.5.dp,
                                fontWeight: FontWeight.w400,
                                textAlign: TextAlign.right,
                              ),
                              AppText(
                                text: AppString().myMarkInDoubleQuotes,
                                color: Colors.white,
                                fontSize: 15.dp,
                                fontWeight: FontWeight.w500,
                                textAlign: TextAlign.right,
                              ),
                              AppText(
                                text: AppString().section,
                                color: Colors.white,
                                fontSize: 12.5.dp,
                                textAlign: TextAlign.right,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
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
    );
  }

  Future<bool> _requestCameraPermission(BuildContext context) async {
    final status = await Permission.camera.request();
    return true;
    // if (status.isGranted) {
    //   return true;
    // } else {
    //   _showPermissionDeniedDialog(context, AppString().camera);
    //   return false;
    // }
  }

  void _showPermissionDeniedDialog(BuildContext context, String permission) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("$permission ${AppString().cameraPermissionDenied}"),
        content: Text(
          AppString().grantPermissionMessage,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppString().cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // openAppSettings();
            },
            child: Text(AppString().openSettings),
          ),
        ],
      ),
    );
  }

  Widget loadingWidget() {
    // Implement your loading widget here
    return const Center(child: CircularProgressIndicator());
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
