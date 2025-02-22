import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/strings_utils.dart';

import '../../../model/post_like_list_model.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/list_view.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../controller/home_controller.dart';

class PostLikeWidget extends StatefulWidget {
  final int postId;

  const PostLikeWidget({
    super.key,
    required this.postId,
  });

  @override
  State<PostLikeWidget> createState() => _PostLikeWidgetState();
}

class _PostLikeWidgetState extends State<PostLikeWidget> {
  final HomeController homeController = Get.find();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (homeController.commentHasMoreData.value &&
            !homeController.isPostLikeLoading.value) {
          homeController.getPostLikeListController(
              page: homeController.postCurrentPage.value,
              postId: widget.postId);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Icon(
              Icons.more_horiz_sharp,
              color: Colors.grey,
              size: 46.dp,
            ),
          ),
          Center(
              child: AppText(
            text: AppString().likes,
            fontSize: 16.dp,
            color: Colors.black,
            fontWeight: FontWeight.w700,
          )),
          Obx(
            () =>
                // homeController.isPostLikeLoading.value
                // ? loadingWidget()
                // :
                (homeController.postLikeListModel.value.data?.data ?? [])
                        .isEmpty
                    ? Center(
                        child: AppText(
                          text: AppString().newPost,
                          fontWeight: FontWeight.w400,
                          fontSize: 17.dp,
                          textAlign: TextAlign.center,
                          letterSpacing: 0.5,
                        ),
                      )
                    : CustomListView<PostLikeList>(
                        listOfData:
                            homeController.postLikeListModel.value.data?.data ??
                                [],
                        itemBuilder: (context, postLike, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Column(
                              children: [
                                Table(
                                  columnWidths: const {
                                    0: FlexColumnWidth(1),
                                    1: FlexColumnWidth(9),
                                  },
                                  children: [
                                    TableRow(children: [
                                      roundNetworkCacheImgWidget(
                                          imageUrl: postLike.profileImage ?? '',
                                          height: 29.dp,
                                          width: 29.dp,
                                          fit: BoxFit.contain),
                                      Padding(
                                        padding: EdgeInsets.only(left: 8.dp),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            AppText(
                                              text: postLike.name ?? '',
                                              fontWeight: FontWeight.w700,
                                              fontSize: 14.dp,
                                            ),
                                            SizedBox(
                                              height: 5.dp,
                                            ),
                                            // AppText(
                                            //   text: AppDateFormatter()
                                            //       .calculateDaysToGoFor(
                                            //       postLike
                                            //           .createdAt
                                            //           .toString()),
                                            //   fontWeight: FontWeight.w400,
                                            //   fontSize: 13.dp,
                                            //   color: Colors.grey,
                                            // ),
                                          ],
                                        ),
                                      ),
                                    ])
                                  ],
                                ),
                                Divider(
                                  height: 11.dp,
                                )
                              ],
                            ),
                          );
                        }),
          ),
        ],
      ),
    );
  }
}
