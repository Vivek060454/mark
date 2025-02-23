import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/home/widget/rotated_dotted_circular_image.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../helper/shared_preference.dart';
import '../../../utils/assets.dart';
import '../../../widgets/icon_widget.dart';

class MenuOption extends StatefulWidget {
  final bool? fromMyMark;

  const MenuOption({super.key, this.fromMyMark = false});

  @override
  State<MenuOption> createState() => _MenuOptionState();
}

class _MenuOptionState extends State<MenuOption> {
  OverlayEntry? _overlayEntry;
  final GlobalKey _menuKey = GlobalKey();
  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';
  late CrispConfig config;

  @override
  void initState() {
    super.initState();
    config = CrispConfig(
      websiteID: websiteID,
      user: User(
        email: AppSharedPreference.getEmail,
        nickName: AppSharedPreference.getUserName,
      ),
    );
  }

  /// Toggle overlay visibility
  void _toggleMenu() {
    if (_overlayEntry != null) {
      _removeOverlay();
    } else {
      _showOverlay();
    }
  }

  /// Show overlay menu
  void _showOverlay() {
    final RenderBox renderBox =
        _menuKey.currentContext!.findRenderObject() as RenderBox;
    final Offset position = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            Positioned(
              // top: -0,
              // right: -0,
              child: MyRippleEffectWidget(
                onTap: _toggleMenu,
                child: Container(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft, // Start of the gradient
                      end: Alignment.bottomRight, // End of the gradient
                      colors: [
                        AppColors.shadeGreyColor.withOpacity(0.6),
                        // First color
                        AppColors.shadeGrey1Color.withOpacity(0.6)
                        // First color
                      ],
                    ),
                  ),
                ),
                // child: SizedBox(
                //   width: 300,
                //   height: 300,
                //   child: CustomPaint(
                //     painter: QuarterCirclePainter(),
                //   ),
                // ),
              ),
            ),

            // Positioned(
            //     top: position.dy + 10,
            //     right: 90,
            //     child: MyRippleEffectWidget(
            //         onTap: ()async{
            //           Get.toNamed(Routes.chatRoomScreen);
            //           // await FlutterCrispChat.openCrispChat(config: config);
            //           _removeOverlay();
            //         },
            //         child: IconWidget(
            //           image: IconsAsset.chat,
            //           height: 32.dp,
            //           width: 32.dp,
            //         ))),
            Positioned(
                top: position.dy + 60,
                right: 65,
                child: MyRippleEffectWidget(
                  onTap: () async {
                    Get.toNamed(Routes.notificationScreen);
                    _removeOverlay();
                  },
                  child: IconWidget(
                    image: IconsAsset.notification,
                    height: 32.dp,
                    width: 32.dp,
                  ),
                )),
            Positioned(
                top: position.dy + 90,
                right: 15,
                child: MyRippleEffectWidget(
                    onTap: () {
                      Get.toNamed(Routes.profile);
                      _removeOverlay();
                    },
                    child: IconWidget(
                      image: IconsAsset.profile,
                      width: MediaQuery.of(context).size.height * 0.045,
                      height: MediaQuery.of(context).size.height * 0.045,
                    )))
          ],
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  /// Remove overlay menu
  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: _menuKey,
      onTap: _toggleMenu,
      child: ProfilePictureWidget(
        fromMyMark: widget.fromMyMark,
      ),
    );
  }
}

class QuarterCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..shader = const RadialGradient(
        center: Alignment.topRight,
        radius: 1.0,
        colors: [
          Colors.transparent,
          Colors.transparent,
          Colors.transparent,
          Colors.white,
        ],
        stops: [0.0, 0.3, 0.6, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    Rect rect = Rect.fromLTWH(size.width / 2 - 50, 0, size.width, size.height);

    canvas.drawArc(
      rect,
      3.14 / 2,
      3.14 / 2,
      true,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
