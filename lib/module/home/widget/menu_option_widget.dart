import 'dart:io';

import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/home/widget/rotated_dotted_circular_image.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../helper/shared_preference.dart';
import '../../../utils/assets.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/network_cache_image_widget.dart';

class MenuOption extends StatefulWidget {
  const MenuOption({super.key});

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

              top: -110, // Align to top
              right: -50, // Align to the right
              child: MyRippleEffectWidget(
                onTap:  _toggleMenu,
                child: Container(
                  width: 300, // Increased width of the container
                   height: 300, // Increased height of the container
                  child: CustomPaint(
                    painter: QuarterCirclePainter(),
                  ),
                ),
              ),),
            
// Positioned(
//     top: 1,
//     right: 1,
//     child: IconWidget(image: IconsAsset.quaterCircle)),
//
//             Positioned(
//                 top: position.dy + 10,
//                 right: 90,
//                 child: MyRippleEffectWidget(
//                     onTap: ()async{
//                       Get.toNamed(Routes.chatRoomScreen);
//                       // await FlutterCrispChat.openCrispChat(config: config);
//                       _removeOverlay();
//                     },
//                     child: IconWidget(
//                       image: IconsAsset.chat,
//                       height: 32.dp,
//                       width: 32.dp,
//                     ))),
//             Positioned(
//                 top: position.dy + 60,
//                 right: 65,
//                 child: IconWidget(
//                   image: IconsAsset.notification,
//                   height: 32.dp,
//                   width: 32.dp,
//                 )),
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
                      height: 32.dp,
                      width: 32.dp,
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
      child: const ProfilePictureWidget(),
    );
  }
}

class QuarterCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..shader = RadialGradient(
        center: Alignment.topRight, // Start the gradient from the top-right
        radius: 1.0, // Full radius of the arc
        colors: [
          Colors.transparent, // Start color (transparent at the top-right corner)
          Colors.transparent, // Continue transparent to allow top-right transparency
          Colors.transparent, // Transition to white
          Colors.white, // End color (white at the bottom-left corner)
        ],
        stops: [0.0, 0.3, 0.6, 1.0], // Stops for each color, defining the gradient points
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)); // Define the area for the gradient

    // Create a Rect for the bounding box, now positioned at the top-right corner
    Rect rect = Rect.fromLTWH(size.width / 2 - 50, 0, size.width, size.height);

    // Draw the 1/4 circle (arc) with the gradient paint
    canvas.drawArc(
      rect, // The bounding box for the arc
      3.14 / 2, // Start angle in radians (90 degrees, so it starts from top-right)
      3.14 / 2, // Sweep angle (90 degrees in radians)
      true, // Use the center of the rect to draw the arc
      paint, // Apply the gradient paint
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false; // No need to repaint unless the canvas changes
  }
}


