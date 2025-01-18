import 'dart:convert';

import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../utils/assets.dart';
import '../../../widgets/icon_widget.dart';

class MenuOption extends StatefulWidget {
  const MenuOption({
    super.key,
  });

  @override
  State<MenuOption> createState() => _MenuOptionState();
}

class _MenuOptionState extends State<MenuOption> {
  OverlayEntry? _overlayEntry;

  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';
  late CrispConfig config;
  @override
  void initState() {
    config = CrispConfig(
        websiteID: websiteID,
        user: User(
          email: 'vivek.prajapati@kanishkaSoftware.com' ,
          nickName: "vivek",
        ),
        // sessionSegment:jsonEncode(["Investor", "App", "$platformDevice"])
    );

    // log("naem $name email $emailID  segment ${config.sessionSegment}"  );
    setState(() {});

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height *0.2,
      width:  MediaQuery.of(context).size.width * 0.4,
      child: Stack(
        children: [
          Positioned(
              top: 0,
              right: 75,
              child: MyRippleEffectWidget(
                  onTap: ()async{
                    await FlutterCrispChat.openCrispChat(config: config);
                  },
                  child: IconWidget(image: IconsAsset.chat,height: 32.dp,width: 32.dp,))),
          Positioned(
              top: 50,
              right: 50,
              child: IconWidget(image: IconsAsset.notification,height: 32.dp,width: 32.dp,)),
          Positioned(
              top: 80,
              right: 0,
              child: MyRippleEffectWidget(
                  onTap: (){
                    Get.toNamed(Routes.profile);
                  },
                  child: IconWidget(image: IconsAsset.profile,height: 32.dp,width: 32.dp,)))

        ],
      ),
    );
  }
}
