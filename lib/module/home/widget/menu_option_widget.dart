import 'dart:io';

import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../helper/shared_preference.dart';
import '../../../utils/assets.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/network_cache_image_widget.dart';

class MenuOption extends StatefulWidget {
  const MenuOption({Key? key}) : super(key: key);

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
    final RenderBox renderBox = _menuKey.currentContext!.findRenderObject() as RenderBox;
    final Offset position = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            Positioned(
                top:  position.dy+10 ,
                right: 90,
                child: MyRippleEffectWidget(
                    onTap: ()async{
                      await FlutterCrispChat.openCrispChat(config: config);
                      _removeOverlay();
                    },
                    child: IconWidget(image: IconsAsset.chat,height: 32.dp,width: 32.dp,))),
            Positioned(
                top:  position.dy + 60,
                right: 65,
                child: IconWidget(image: IconsAsset.notification,height: 32.dp,width: 32.dp,)),
            Positioned(
                top:  position.dy + 90,
                right: 15,
                child: MyRippleEffectWidget(
                    onTap: (){
                      Get.toNamed(Routes.profile);
                      _removeOverlay();
                    },
                    child: IconWidget(image: IconsAsset.profile,height: 32.dp,width: 32.dp,)))

            // Positioned(
            //   top: position.dy + renderBox.size.height,
            //   right: 16, // Adjust the right padding if necessary
            //   child: Column(
            //     children: [
            //       MyRippleEffectWidget(
            //         onTap: () async {
            //           await FlutterCrispChat.openCrispChat(config: config);
            //           _removeOverlay();
            //         },
            //         child: IconWidget(
            //           image: IconsAsset.chat,
            //           height: 32,
            //           width: 32,
            //         ),
            //       ),
            //       const SizedBox(height: 16),
            //       MyRippleEffectWidget(
            //         onTap: () {
            //           debugPrint("Notification tapped");
            //           _removeOverlay();
            //         },
            //         child: IconWidget(
            //           image: IconsAsset.notification,
            //           height: 32,
            //           width: 32,
            //         ),
            //       ),
            //       const SizedBox(height: 16),
            //       MyRippleEffectWidget(
            //         onTap: () {
            //           Get.toNamed(Routes.profile);
            //           _removeOverlay();
            //         },
            //         child: IconWidget(
            //           image: IconsAsset.profile,
            //           height: 32,
            //           width: 32,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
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
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Center(
          child: ClipOval(
            child: Image.file(
              File(AppSharedPreference.getOfflineProfileImage ?? ''),
              height: 32,
              width: 32,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return roundNetworkCacheImgWidget(
                  imageUrl: AppSharedPreference.getOnlineProfileImage ?? '',
                  height: 32,
                  width: 32,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
