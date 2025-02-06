import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:shimmer/shimmer.dart';

import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../utils/strings_utils.dart';
import '../../widgets/app_text.dart';
import '../../widgets/image _view_widget.dart';
import '../home/service/home_service.dart';
import '../home/widget/menu_option_widget.dart';
import 'controller/connect_hub_controller.dart';

class ConnectHubDetail extends StatefulWidget {
  final int id;

  const ConnectHubDetail({super.key, required this.id});

  @override
  State<ConnectHubDetail> createState() => _ConnectHubDetailState();
}

class _ConnectHubDetailState extends State<ConnectHubDetail> {
  final ConnectHubController connectHubController = Get.put(ConnectHubController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      connectHubController.getConnectHubDetailsController(widget.id);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            title: AppText(
              text: AppString().details,
              fontSize: 19.dp,
              fontWeight: FontWeight.w600,
              fontFamily: AppString.tcccFontFamilyName,
              color: AppColors.blackTextColor,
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
          child: Obx(
            () => SingleChildScrollView(
              child: connectHubController.isConnectHubDetailLoading.value
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        children: [
                          Shimmer.fromColors(
                            baseColor: AppColors.containerBgColor,
                            highlightColor: AppColors.containerBgColor.withOpacity(0.1),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 200.dp,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.primaryColor1,
                                        AppColors.lightOrangeColor,
                                        AppColors.darkOrangeColor,
                                        AppColors.dashboardColor
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.symmetric(vertical: 8),
                                  height: 8.dp,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.primaryColor1,
                                        AppColors.lightOrangeColor,
                                        AppColors.darkOrangeColor,
                                        AppColors.dashboardColor
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.symmetric(vertical: 4),
                                  height: 8.dp,
                                  width: MediaQuery.of(context).size.width * 0.6,
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.primaryColor1,
                                        AppColors.lightOrangeColor,
                                        AppColors.darkOrangeColor,
                                        AppColors.dashboardColor
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.symmetric(vertical: 4),
                                      height: 25.dp,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4),
                                        gradient: const LinearGradient(
                                          colors: [
                                            AppColors.primaryColor1,
                                            AppColors.lightOrangeColor,
                                            AppColors.darkOrangeColor,
                                            AppColors.dashboardColor
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15.dp,
                                    ),
                                    Container(
                                      margin: const EdgeInsets.symmetric(vertical: 4),
                                      height: 25.dp,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4),
                                        gradient: const LinearGradient(
                                          colors: [
                                            AppColors.primaryColor1,
                                            AppColors.lightOrangeColor,
                                            AppColors.darkOrangeColor,
                                            AppColors.dashboardColor
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AspectRatio(
                          aspectRatio: 14 / 9,
                          child: ImageView(
                            // height: 400.h,
                            size: size,
                            image: connectHubController.connectHubDetailModel.value.data?.file ?? '',
                          ),
                        ),
                        SizedBox(
                          height: 10.dp,
                        ),
                        Table(
                          columnWidths: const {0: FlexColumnWidth(8), 1: FlexColumnWidth(2)},
                          children: [
                            TableRow(children: [
                              AppText(
                                text: connectHubController.connectHubDetailModel.value.data?.headline ?? '',
                                fontSize: 16.dp,
                                fontWeight: FontWeight.w400,
                              ),
                              Align(
                                alignment: Alignment.topRight,
                                child: MyRippleEffectWidget(
                                  onTap: () {
                                    downloadAndShareImage(
                                        connectHubController.connectHubDetailModel.value.data?.file ?? '',
                                        connectHubController.connectHubDetailModel.value.data?.headline ?? '',
                                        '');
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(top: 6),
                                    decoration:
                                        const BoxDecoration(shape: BoxShape.circle, color: AppColors.outlineColor),
                                    child: IconWidget(
                                      image: IconsAsset.share2,
                                      imageColor: AppColors.primaryColor1,
                                      padding: const EdgeInsets.all(11),
                                      height: 16.dp,
                                      width: 16.dp,
                                    ),
                                  ),
                                ),
                              )
                            ])
                          ],
                        ),
                        AppText(
                          text: connectHubController.connectHubDetailModel.value.data?.createdAt
                                  .toString()
                                  .substring(1, 10) ??
                              '',
                          fontWeight: FontWeight.w400,
                          fontSize: 11.dp,
                          color: AppColors.black1TextColor,
                        ),
                        SizedBox(
                          height: 10.dp,
                        ),
                        AppText(
                          text: connectHubController.connectHubDetailModel.value.data?.description ?? '',
                        )
                      ],
                    ),
            ),
          )),
    );
  }
}
