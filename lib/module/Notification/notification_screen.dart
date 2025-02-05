import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mark_app/module/Notification/controller/notification_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../utils/assets.dart';
import '../../widgets/network_cache_image_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationController notificationController = Get.find();

  @override
  void initState() {
    notificationController.notificationHeader.value == 'all';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            centerTitle: true,
            elevation: 0,
            backgroundColor: AppColors.white,
            title: AppText(
              text: AppString().notification,
              fontWeight: FontWeight.w400,
              fontFamily: AppString.aBeeZeeFont,
              fontSize: 19.dp,
            ),
            leadingWidth: 30.dp,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(
                fit: BoxFit.scaleDown,
                IconsAsset.back,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyRippleEffectWidget(
                      onTap: () {
                        notificationController.notificationHeader.value = 'all';
                      },
                      child: _headerNotification(
                          AppString().all,
                          notificationController.notificationHeader.value == 'all'
                              ? AppColors.primaryColor1
                              : AppColors.black1TextColor,
                          notificationController.notificationHeader.value =='all' ? true : false)),
                  MyRippleEffectWidget(
                      onTap: () {
                        notificationController.notificationHeader.value = 'unread';
                      },
                      child: _headerNotification(
                          AppString().unread,
                          notificationController.notificationHeader.value == 'unread'
                              ? AppColors.primaryColor1
                              : AppColors.black1TextColor,
                          notificationController.notificationHeader.value == 'unread' ? true : false)),
                  MyRippleEffectWidget(
                      onTap: () {
                        notificationController.notificationHeader.value = 'unread';
                      },
                      child: _headerNotification(
                          AppString().read,
                          notificationController.notificationHeader.value == 'read'
                              ? AppColors.primaryColor1
                              : AppColors.black1TextColor,
                          notificationController.notificationHeader.value == 'read' ? true : false)),
                ],
              ),
            ),
            const Divider(
              height: 0,
              color: AppColors.outlineColor,
              thickness: 1,
            ),
            Expanded(
                child: CustomListView(
                    listOfData: ['1', '2'],
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, notification, index) {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: ListTile(
                              leading: Stack(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: roundNetworkCacheImgWidget(
                                        imageUrl: 'comment.profileImage' ?? '',
                                        errorWidget: (p0, p1, p2) => Container(
                                              height: 22.dp,
                                              width: 22.dp,
                                              decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.grey),
                                            ),
                                        height: 29.dp,
                                        width: 29.dp,
                                        fit: BoxFit.contain),
                                  ),
                                  Positioned(
                                    top: 0,
                                    left: 0,
                                    child: Container(
                                      height: 8.dp,
                                      width: 8.dp,
                                      decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primaryColor1),
                                    ),
                                  )
                                ],
                              ),
                              title: AppText(
                                text: 'Lorem ipsum dolor sit amet, consectetur adipisc ',
                                fontSize: 13.dp,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                fontFamily: AppString.interFont,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black3TextColor,
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 13),
                                child: AppText(
                                  text: 'Last Wednesday at 9:42 AM',
                                  fontSize: 13.dp,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  fontFamily: AppString.interFont,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.grey1TextColor,
                                ),
                              ),
                            ),
                          ),
                          Divider(
                            color: AppColors.outlineColor,
                            height: 0,
                          )
                        ],
                      );
                    }))
          ],
        ),
      ),
    );
  }

  Padding _headerNotification(String title, Color color, bool status) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11),
      child: Column(
        children: [
          MyRippleEffectWidget(
              child: AppText(
            text: title,
            fontSize: 16.dp,
            fontWeight: FontWeight.w500,
            fontFamily: AppString.interFont,
          )),
          status
              ? Container(
                  margin: const EdgeInsets.only(top: 8),
                  height: 3.dp,
                  decoration: BoxDecoration(
                      color: color,
                      border: Border(bottom: BorderSide(color: color)),
                      borderRadius:
                          const BorderRadius.only(bottomRight: Radius.circular(8), bottomLeft: Radius.circular(8))),
                  child: AppText(
                    text: title,
                    fontSize: 16.dp,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppString.interFont,
                  ),
                )
              : Container(
                  margin: const EdgeInsets.only(top: 8),
                ),
        ],
      ),
    );
  }
}
