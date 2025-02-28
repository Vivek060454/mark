import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/connect_hub/connect_hub_detail.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/image%20_view_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/list_view.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../helper/check_internet_connection.dart';
import '../../helper/snackbar_helper.dart';
import '../../model/connect_hub_model.dart';
import '../../utils/app_colors.dart';
import 'controller/connect_hub_controller.dart';

class ConnectHubListWidget extends StatefulWidget {
  final int type;

  const ConnectHubListWidget({
    super.key,
    required this.type,
  });

  @override
  State<ConnectHubListWidget> createState() => _ConnectHubListWidgetState();
}

class _ConnectHubListWidgetState extends State<ConnectHubListWidget> {
  final ConnectHubController connectHubController =
      Get.put(ConnectHubController());

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (connectHubController.connectHasMoreData.value &&
            !connectHubController.isConnectLoading.value) {
          connectHubController.geConnectHubApi(
              page: connectHubController.connectCurrentPage.value,
              type: widget.type);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      child: Obx(
        () =>   connectHubController.isConnectOnceLoading.value?const CircularLoader():(



            connectHubController.connectHubModel.value.data?.data ?? [])
                .isEmpty
            ? Center(
                child: AppText(
                  text: AppString().noDataFound,
                  fontWeight: FontWeight.w400,
                  fontSize: 17.dp,
                  textAlign: TextAlign.center,
                  letterSpacing: 0.5,
                ),
              )
            : SizedBox(
                height: MediaQuery.of(context).size.height * 0.75,
                child: connectHubController.selectedIndexType.value == 1
                    ? CustomListViewV2<ConnectDataList>(
                  padding: const EdgeInsets.only(bottom: 55,),
                        fetchMore:
                            connectHubController.connectHasMoreData.value,
                        controller: _scrollController,
                        loader: const Center(
                          child: CircularLoader(),
                        ),
                        listOfData: connectHubController
                                .connectHubModel.value.data?.data ??
                            [],
                        itemBuilder: (context, connectHub, index) {
                          final safeIndex = index ;
                          final listLength = connectHubController
                                  .connectHubModel.value.data?.data?.length ??
                              0;
                          final fileType = connectHubController.connectHubModel
                                  .value.data?.data?[safeIndex].file ??
                              '';

                          final isImage =
                              fileType.toLowerCase().contains('.png') ||
                                  fileType.toLowerCase().contains('.jpg') ||
                                  fileType.toLowerCase().contains('.jpeg') ||
                                  fileType.toLowerCase().contains('.svg') ||
                                  fileType.toLowerCase().contains('.jfif');

                          final isVideo =
                              fileType.toLowerCase().contains('.mp4') ||
                                  fileType.toLowerCase().contains('.mkv') ||
                                  fileType.toLowerCase().contains('.mov') ||
                                  fileType.toLowerCase().contains('.webm');

                          // final isPDF = fileType.toLowerCase().contains('.pdf');
                          // final isExcel =
                          //     fileType.toLowerCase().contains('.xls') ||
                          //         fileType.toLowerCase().contains('.xlsx');
                          // final isWord =
                          //     fileType.toLowerCase().contains('.doc') ||
                          //         fileType.toLowerCase().contains('.docx');
                          // final isText =
                          //     fileType.toLowerCase().contains('.txt');

                          // final isOtherFile =
                          //     !isPDF && !isExcel && !isWord && !isText;

                          if (safeIndex % 3 == 0 &&
                              safeIndex + 1 < listLength) {

                            return Row(
                              children: [
                                Flexible(
                                  flex: safeIndex % 4 == 0 ? 6 : 4,
                                  child: cardWidget(connectHub, isImage,
                                      context, safeIndex, isVideo),
                                ),
                                Flexible(
                                  flex: safeIndex % 4 == 0 ? 4 : 6,
                                  child: cardWidget(connectHub, isImage,
                                      context, safeIndex + 1, isVideo),
                                ),
                              ],
                            );
                          } else if (safeIndex % 3 != 2) {
                            return const SizedBox.shrink();
                          } else {
                            return cardWidget(connectHub, isImage, context,
                                safeIndex, isVideo);
                          }
                        },
                      )
                    : Padding(
                        padding: const EdgeInsets.only(bottom: 58.0),
                        child: CustomListView<ConnectDataList>(
                            padding: EdgeInsets.zero,
                            fetchMore:
                                connectHubController.connectHasMoreData.value,
                            controller: _scrollController,
                            loader: const Center(
                              child: CircularLoader(),
                            ),
                            listOfData: connectHubController
                                    .connectHubModel.value.data?.data ??
                                [],
                            itemBuilder: (context, connectHub, index) {
                              return MyRippleEffectWidget(
                                onTap: () async {
                                  if (!await CheckInternetConnection()
                                      .internetAvailable()) {
                                    AppSnackBar.noInterNetSnackBar();
                                    return;
                                  }
                                  Get.to(
                                    ConnectHubDetail(
                                      id: connectHub.id ?? 0,
                                    ),
                                  );
                                },
                                child: Container(
                                  height: MediaQuery.of(context).size.height * 0.16,
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    color: AppColors.white,
                                    boxShadow: const [
                                      BoxShadow(
                                        color: AppColors.boxShadeGreyColor,
                                        spreadRadius: 1,
                                        blurRadius: 1,
                                        offset: Offset(0, 1),
                                      ),
                                      // BoxShadow(
                                      //   color:  AppColors.boxShadeGreyColor,
                                      //   spreadRadius: 1,
                                      //   blurRadius: 2,
                                      //   offset: Offset(0, -1),
                                      // ),
                                      // BoxShadow(
                                      //   color:  AppColors.boxShadeGreyColor,
                                      //   spreadRadius: 1,
                                      //   blurRadius: 2,
                                      //   offset: Offset(1, 0),
                                      // ),
                                      // BoxShadow(
                                      //   color:  AppColors.boxShadeGreyColor,
                                      //   spreadRadius: 1,
                                      //   blurRadius: 2,
                                      //   offset: Offset(-1, 0),
                                      // ),
                                    ],
                                  ),
                                  child: Table(
                                    columnWidths: const {
                                      0: FlexColumnWidth(7),
                                      1: FlexColumnWidth(3)
                                    },
                                    children: [
                                      TableRow(children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 11, vertical: 8),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              AppText(
                                                text: connectHub.headline ?? '',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13.dp,
                                                color:
                                                    AppColors.black2TextColor,
                                              ),
                                              AppText(
                                                text: connectHub.description ??
                                                    '',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14.dp,
                                              )
                                            ],
                                          ),
                                        ),
                                        squareNetworkCacheImgWidget(
                                            imageUrl: connectHub.file ?? '',
                                            height: MediaQuery.of(context).size.height * 0.14,

                                            radius: 8),
                                      ])
                                    ],
                                  ),
                                ),
                              );
                            }),
                      ),
              ),
      ),
    );
  }

  MyRippleEffectWidget cardWidget(ConnectDataList connectHub, bool isImage,
      BuildContext context, int safeIndex, bool isVideo) {
    return MyRippleEffectWidget(
      onTap: () async {
        if (!await CheckInternetConnection().internetAvailable()) {
          AppSnackBar.noInterNetSnackBar();
          return;
        }
        Get.to(
          ConnectHubDetail(
            id: connectHubController.connectHubModel.value.data
                ?.data?[safeIndex].id ?? 0,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Stack(
          children: [
            isImage
                ? ImageView(
              play: false,
                    size: MediaQuery.of(context).size,
                    height: MediaQuery.of(context).size.height * 0.16,
                    borderRadius: 8,
                    image: connectHubController.connectHubModel.value.data
                            ?.data?[safeIndex].file ??
                        '')
                : isVideo
                    ? ImageView(
                play: false,
                        size: MediaQuery.of(context).size,
                height: MediaQuery.of(context).size.height * 0.16,
                        borderRadius: 8,
                        image: connectHubController.connectHubModel.value.data
                                ?.data?[safeIndex].file ??
                            '')
                    : Container(
              height: MediaQuery.of(context).size.height * 0.16,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            border: Border.all(color: AppColors.outlineColor),
                            borderRadius: BorderRadius.circular(8)),
                        child: Center(
                          child: Container(

                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.redLightShadeColor,
                            ),
                            child:  IconWidget(
                              // height: 32.dp,width: 32.dp,
                              image: IconsAsset.file,

                              padding: EdgeInsets.all(30),
                            ),
                          ),
                        ),
                      ),
            Positioned(
              bottom: 15,
              left: 5,
              right: 1,
              child: Row(
                mainAxisSize: MainAxisSize.min, // Ensure Row takes minimum space needed
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  isImage||isVideo? Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isImage
                            ? AppColors.white1Color
                            : AppColors.redMediumShadeColor,
                      ),
                      child: IconWidget(
                        image: isImage ? IconsAsset.image :IconsAsset.video,
                        padding: const EdgeInsets.all(8),
                      )):Container(),
                  SizedBox(
                    width: 10.dp,
                  ),
                  Expanded(    child: AppText(
                      maxLines: 2,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      text: connectHub.headline ?? '',
                      color: isImage
                          ? AppColors.lightShadeGreyColor
                          : isVideo
                          ? AppColors.lightShadeGreyColor
                          : AppColors.bottomTextColor,
                      fontSize: 15.dp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
