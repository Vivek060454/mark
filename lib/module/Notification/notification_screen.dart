import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/Notification/controller/notification_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../helper/date_formatter.dart';
import '../../model/notification_model.dart';
import '../../utils/assets.dart';
import '../../widgets/network_cache_image_widget.dart';
import '../../widgets/tag_line_loader.dart';
import '../home/post_detail.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationController notificationController = Get.find();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    notificationController.notificationHeader.value == 'all';
    _scrollController.addListener(() {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        if (notificationController.notificationHasMoreData.value && !notificationController.isNotificationLoading.value) {
          notificationController.getNotificationController(
            page: notificationController.notificationCurrentPage.value,

          );
        }
      }
    });
    notificationController.getNotificationController(page: 1);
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
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => Padding(
                  padding: const EdgeInsets.only(left: 16,right: 16,top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyRippleEffectWidget(
                          onTap: () {
                            notificationController.notificationHeader.value = 'all';
                            notificationController.getNotificationController(page: 1);
                          },
                          child: _headerNotification(
                              AppString().all,
                              notificationController.notificationHeader.value ==
                                      'all'
                                  ? AppColors.primaryColor1
                                  : AppColors.black1TextColor,
                              notificationController.notificationHeader.value ==
                                      'all'
                                  ? true
                                  : false)

                      ),
                      MyRippleEffectWidget(
                          onTap: () {
                            notificationController.notificationHeader.value =
                                'unread';
                            notificationController.getNotificationController(page: 1);

                          },
                          child: _headerNotification(
                              AppString().unread,
                              notificationController.notificationHeader.value ==
                                      'unread'
                                  ? AppColors.primaryColor1
                                  : AppColors.black1TextColor,
                              notificationController.notificationHeader.value ==
                                      'unread'
                                  ? true
                                  : false)),
                      MyRippleEffectWidget(
                          onTap: () {
                            notificationController.notificationHeader.value =
                                'read';
                            notificationController.getNotificationController(page: 1);

                          },
                          child: _headerNotification(
                              AppString().read,
                              notificationController.notificationHeader.value ==
                                      'read'
                                  ? AppColors.primaryColor1
                                  : AppColors.black1TextColor,
                              notificationController.notificationHeader.value ==
                                      'read'
                                  ? true
                                  : false)),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),

                child: const Divider(
                  height: 0,
                  color: AppColors.outlineColor,
                  thickness: 1,
                ),
              ),
            Obx(()=>  notificationController.isNotificationOnceLoading.value
                ? Container()
                : (notificationController.notificationModel.value.data?.data ??
                [])
                .isEmpty
                ? Padding(
                  padding: const EdgeInsets.only(top: 56,left: 16,right: 16),
                  child: Center(
                                child: AppText(
                  text: AppString().noDataFound,
                  fontWeight: FontWeight.w400,
                  fontSize: 17.dp,
                  textAlign: TextAlign.center,
                  letterSpacing: 0.5,
                                ),
                              ),
                )
                : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Expanded(
                  child: CustomListView<NotificationList>(
                      listOfData:notificationController.notificationModel.value.data?.data??[],
                      padding: EdgeInsets.zero,


                      fetchMore:
                      notificationController.notificationHasMoreData.value,
                      loader: const CircularLoader(),

                      // listOfData: data ?? [],
                      controller: _scrollController,

                      itemBuilder: (context, notification, index) {
                        return Column(
                          children: [
                            Padding(
                              padding:
                              const EdgeInsets.symmetric(vertical: 8),
                              child: MyRippleEffectWidget(
                                onTap: (){
                                 if( notification.isRead==0){
                                   notificationController.updateNotificationController(id: notification.id??0);

                                 }
                                 else{

                                 }
                                  Get.to(
                                      PostDetailScreen(
                                        isNavigatedFromExecution: false,
                                        postId: notification.postId ?? 0,
                                        postType: 1,

                                      ));
                                },
                                child: ListTile(
                                  leading: Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: roundNetworkCacheImgWidget(
                                            imageUrl:
                                            'comment.profileImage' ??
                                                '',
                                            errorWidget: (p0, p1, p2) =>
                                                Container(
                                                  height: 22.dp,
                                                  width: 22.dp,
                                                  decoration: BoxDecoration(
                                                      shape:
                                                      BoxShape.circle,
                                                      color:
                                                      AppColors.grey),
                                                ),
                                            height: 29.dp,
                                            width: 29.dp,
                                            fit: BoxFit.contain),
                                      ),
                                           Positioned(
                                        top: 0,
                                        left: 0,
                                        child: notification.isRead==0?Container(
                                          height: 8.dp,
                                          width: 8.dp,
                                          decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              color:
                                              AppColors.primaryColor1),
                                        ):Container(),
                                      )
                                    ],
                                  ),
                                  title: AppText(
                                    text:
                                    notification.notification??'',
                                    fontSize: 13.dp,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    fontFamily: AppString.interFont,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.black3TextColor,
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 13),
                                    child: AppText(
                                      text:  AppDateFormatter()
                                          .calculateDaysToGoFor(
                                          notification.updatedAt
                                              .toString()),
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
                            ),
                            const Divider(
                              color: AppColors.outlineColor,
                              height: 0,
                            )
                          ],
                        );
                      })),
                ),),

            ],
          ),
          Obx(()=> (notificationController.isNotificationOnceLoading.value)?
        Container(
            color: AppColors.redLightShadeColor.withOpacity(0.6),
      child: const CircularLoader()):const SizedBox())
        ],
      ),
    );
  }

  Padding _headerNotification(String title, Color color, bool status) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11),
      child: Column(
        children: [
          MyRippleEffectWidget(
              child: IntrinsicWidth(
                child: Center(
                  child: AppText(
                              text: title,
                              fontSize: 16.dp,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppString.interFont,
                            ),
                ),
              )),
          status
              ? Container(
                  margin: const EdgeInsets.only(top: 8),
                  height: 3.dp,
                  decoration: BoxDecoration(
                      color: color,
                      border: Border(bottom: BorderSide(color: color)),
                      borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(8),
                          bottomLeft: Radius.circular(8))),
                  child: IntrinsicWidth(
                    child: Center(
                      child: AppText(
                        text: title,
                        fontSize: 16.dp,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppString.interFont,
                      ),
                    ),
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
