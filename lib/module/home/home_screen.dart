import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/model/comment_list_model.dart';
import 'package:mark_app/model/post_like_list_model.dart';
import 'package:mark_app/model/post_list_model.dart';
import 'package:mark_app/module/home/widget/comment_widget.dart';
import 'package:mark_app/module/home/widget/crate_post_widget.dart';
import 'package:mark_app/module/home/widget/post_card_widget.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_appBar.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../helper/date_formatter.dart';
import '../../helper/snackbar_helper.dart';
import '../../utils/assets.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/network_cache_image_widget.dart';
import 'controller/home_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController homeController = Get.put(HomeController());
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (homeController.postHasMoreData.value &&
            !homeController.isPostLoading.value) {
          homeController.getPostController(
            page: homeController.postCurrentPage.value,
          );
        }
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
  }

  apiCall() async {
    await homeController.getPostController(page: 1);
  }

  void _showCreatePostBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return CreatePostBottomSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen'),
        actions: [
          ElevatedButton(
              onPressed: () {
                _showCreatePostBottomSheet(context);
              },
              child: Text('Post'))
        ],
      ),
      // appBar:  CustomAppBar(
      //   title: "Home Screen",
      //
      // ),
      body: Obx(() =>
          // homeController.isPostLoading.value
          //     ? loadingWidget()
          //     :
          (homeController.postModel.value.postData?.data ?? []).isEmpty
              ? Center(
                  child: AppText(
                    text: 'No Data Found...',
                    fontWeight: FontWeight.w400,
                    fontSize: 17.dp,
                    textAlign: TextAlign.center,
                    letterSpacing: 0.5,
                  ),
                )

              // ElevatedButton(onPressed: (){
              //   _showCreatePostBottomSheet(context);
              // }, child: AppText(text: 'Post')),
              : Padding(
                  padding: const EdgeInsets.only(bottom: 55),
                  child: CustomListView<PostListData>(
                      fetchMore: homeController.postHasMoreData.value,
                      controller: _scrollController,
                      loader: Center(
                        child: CircularProgressIndicator(),
                      ),
                      listOfData:
                          homeController.postModel.value.postData?.data ?? [],
                      itemBuilder: (context, post, index) {
                        RxBool isLiked = (post.isLikesByAuthUser == 1).obs;
                        RxInt likesCount = (post.likes ?? 0).obs;
                        return PostCard(
                          post: post,
                          isLiked: isLiked,
                          likesCount: likesCount,
                          onLike: (postId) {
                            homeController.likePostController(postId: postId);
                          },
                          onDislike: (postId) {
                            homeController.disLikePostController(
                                postId: postId);
                          },
                          onComments: (postId) {
                            homeController.getCommentController(
                                page: 1, postId: postId);
                            _buildBottomCommentSheet(postId);
                          },
                          onShares: (postId) {},
                          onLikesList: (postId) {
                            homeController.getPostLikeListController(
                                postId: postId);
                            _buildBottomLikeSheet(postId);
                          },
                        );
                      }),
                )),
    );
  }

  _buildBottomCommentSheet(int postId) {
    return Get.bottomSheet(
      CommentWidget(
        postId: postId,
      ),
      isScrollControlled: true,
    );
  }

  _buildBottomLikeSheet(int postId) {
    return Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(16.0),
        height: MediaQuery.of(context).size.height * 0.9,
        decoration: BoxDecoration(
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
              text: 'Likes',
              fontSize: 16.dp,
              color: Colors.black,
              fontWeight: FontWeight.w700,
            )),
            Obx(
              () => homeController.isPostLikeLoading.value
                  ? loadingWidget()
                  : (homeController.postLikeListModel.value.data?.data ?? [])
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
                      : CustomListView<PostLikeList>(
                          listOfData: homeController
                                  .postLikeListModel.value.data?.data ??
                              [],
                          itemBuilder: (context, postLike, index) {
                            return Column(
                              children: [
                                Table(
                                  columnWidths: {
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
                                              fontSize: 14.dp.dp,
                                            ),
                                            SizedBox(
                                              height: 5.dp,
                                            ),
                                            AppText(
                                              text: '2d',
                                              fontWeight: FontWeight.w400,
                                              fontSize: 13,
                                              color: Colors.grey,
                                            ),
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
                            );
                          }),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}


