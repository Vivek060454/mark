import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/connect_hub/connect_hub_detail.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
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
  final ConnectHubController connectHubController = Get.put(ConnectHubController());

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        if (connectHubController.connectHasMoreData.value && !connectHubController.isConnectLoading.value) {
          connectHubController.geConnectHubApi(page: connectHubController.connectCurrentPage.value, type: widget.type);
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
        () => (connectHubController.connectHubModel.value.data?.data ?? []).isEmpty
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
                    ?CustomListViewV2<ConnectDataList>(
                  padding: EdgeInsets.zero,
                  fetchMore: connectHubController.connectHasMoreData.value,
                  controller: _scrollController,
                  loader: const Center(
                    child: CircularProgressIndicator(),
                  ),
                  listOfData: connectHubController.connectHubModel.value.data?.data ?? [],
                  itemBuilder: (context, connectHub, index) {
                    final safeIndex = index ?? 0; // Provide a default value in case index is null
                    final listLength = connectHubController.connectHubModel.value.data?.data?.length ?? 0;

                    // Ensure index + 1 is valid before using it
                    if (safeIndex % 3 == 0 && safeIndex + 1 < listLength) {
                      // Display a grid view row with alternating 7:3 and 3:7 ratios
                      return Row(
                        children: [
                          Flexible(
                            flex: safeIndex % 4 == 0 ? 6 : 4,
                            child: MyRippleEffectWidget(
                              onTap: () async {
                                if (!await CheckInternetConnection().internetAvailable()) {
                                  AppSnackBar.noInterNetSnackBar();
                                  return;
                                }
                                Get.to(
                                  ConnectHubDetail(
                                    id: connectHub.id ?? 0,
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                child: Stack(
                                  children: [
                                    squareNetworkCacheImgWidget(
                                        imageUrl: connectHubController.connectHubModel.value.data?.data?[safeIndex].file ?? '',
                                        height: 110.dp,
                                        fit: BoxFit.cover,
                                        width: double.infinity, // Make image take full width
                                        radius: 8),
                                    Positioned(
                                      bottom: 5,
                                      left: 5,
                                      child: AppText(
                                        text: connectHub.headline ?? '',
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Flexible(
                            flex: safeIndex % 4 == 0 ? 4 : 6,
                            child: MyRippleEffectWidget(
                              onTap: () async {
                                if (!await CheckInternetConnection().internetAvailable()) {
                                  AppSnackBar.noInterNetSnackBar();
                                  return;
                                }
                                Get.to(
                                  ConnectHubDetail(
                                    id: connectHub.id ?? 0,
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                child: Stack(
                                  children: [
                                    squareNetworkCacheImgWidget(
                                        imageUrl: connectHubController.connectHubModel.value.data?.data?[safeIndex + 1].file ?? '',
                                        height: 110.dp,
                                        fit: BoxFit.cover,
                                        width: double.infinity, // Make image take full width
                                        radius: 8),
                                    Positioned(
                                      bottom: 5,
                                      left: 5,
                                      child: AppText(
                                        text: connectHub.headline ?? '',
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    } else if (safeIndex % 3 != 2) {
                      return SizedBox.shrink();
                    } else {
                      return MyRippleEffectWidget(
                        onTap: () async {
                          if (!await CheckInternetConnection().internetAvailable()) {
                            AppSnackBar.noInterNetSnackBar();
                            return;
                          }
                          Get.to(
                            ConnectHubDetail(
                              id: connectHub.id ?? 0,
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          child: Stack(
                            children: [
                              squareNetworkCacheImgWidget(
                                  imageUrl: connectHubController.connectHubModel.value.data?.data?[safeIndex].file ?? '',
                                  height: 110.dp,
                                  fit: BoxFit.cover,
                                  width: double.infinity, // Make image take full width
                                  radius: 8),
                              Positioned(
                                bottom: 5,
                                left: 5,
                                child: AppText(
                                  text: connectHub.headline ?? '',
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                  },
                )

                    : Padding(
                        padding: const EdgeInsets.only(bottom: 58.0),
                        child: CustomListView<ConnectDataList>(
                            padding: EdgeInsets.zero,
                            fetchMore: connectHubController.connectHasMoreData.value,
                            controller: _scrollController,
                            loader: const Center(
                              child: CircularProgressIndicator(),
                            ),
                            listOfData: connectHubController.connectHubModel.value.data?.data ?? [],
                            itemBuilder: (context, connectHub, index) {
                              return MyRippleEffectWidget(
                                onTap: () async {
                                  if (!await CheckInternetConnection().internetAvailable()) {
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
                                  margin: const EdgeInsets.symmetric(vertical: 8),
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
                                    columnWidths: const {0: FlexColumnWidth(7), 1: FlexColumnWidth(3)},
                                    children: [
                                      TableRow(children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              AppText(
                                                text: connectHub.headline ?? '',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13.dp,
                                                color: AppColors.black2TextColor,
                                              ),
                                              AppText(
                                                text: connectHub.description ?? '',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14.dp,
                                              )
                                            ],
                                          ),
                                        ),
                                        squareNetworkCacheImgWidget(imageUrl: connectHub.file ?? '', radius: 8),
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
}
