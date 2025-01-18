import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';

import '../../../helper/check_internet_connection.dart';
import '../../../helper/date_formatter.dart';
import '../../../helper/snackbar_helper.dart';
import '../../../utils/assets.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/custom_textfield.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/list_view.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';
import '../../model/connect_hub_model.dart';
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
      padding: const EdgeInsets.all(16.0),
      height: MediaQuery.of(context).size.height * 0.95,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      child: Obx(
        () => (connectHubController.connectHubModel.value.data?.data ?? [])
                .isEmpty
            ? Center(
                child: AppText(
                  text: 'No Data Found...',
                  fontWeight: FontWeight.w400,
                  fontSize: 17.dp,
                  textAlign: TextAlign.center,
                  letterSpacing: 0.5,
                ),
              )
            : SizedBox(
              height: MediaQuery.of(context).size.height * 0.75,
              child: CustomListView<ConnectDataList>(
                padding: EdgeInsets.zero,
                  fetchMore:
                      connectHubController.connectHasMoreData.value,
                  controller: _scrollController,
                  loader: const Center(
                    child: CircularProgressIndicator(),
                  ),
                  listOfData: connectHubController
                          .connectHubModel.value.data?.data ??
                      [],
                  itemBuilder: (context, connectHub, index) {
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: Table(
                        columnWidths: {
                          0: FlexColumnWidth(3),
                          1: FlexColumnWidth(7)
                        },
                        children: [
                          TableRow(children: [


                            squareNetworkCacheImgWidget(
                                imageUrl: connectHub.file ?? '',
                                radius: 8),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 11),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  AppText(text: connectHub.headline ?? '',maxLines: 2,overflow: TextOverflow.ellipsis,fontWeight: FontWeight.w400,fontSize: 14.dp,)
                                ],
                              ),
                            )
                          ])
                        ],
                      ),
                    );
                  }),
            ),
      ),
    );
  }
}
