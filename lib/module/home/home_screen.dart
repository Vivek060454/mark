import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/model/comment_list_model.dart';
import 'package:mark_app/model/post_like_list_model.dart';
import 'package:mark_app/model/post_list_model.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_appBar.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/read_more_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../helper/snackbar_helper.dart';
import '../../utils/app_colors.dart';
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
    // _scrollController.addListener(() {
    //   if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
    //     if (homeController.commentHasMoreData.value && !homeController.isPostLoading.value) {
    //       homeController.getPostController(page: ++homeController.commentCurrentPage.value);
    //     }
    //   }
    // });
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
  }

  apiCall() async {
    await homeController.getPostController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Home Screen",
      ),
      body: Obx(() => homeController.isPostLoading.value
          ? loadingWidget()
          : (homeController.postModel.value.data?.data ?? []).isEmpty
              ? Center(
                  child: AppText(
                    text: 'No Data Found...',
                    fontWeight: FontWeight.w400,
                    fontSize: 17.dp,
                    textAlign: TextAlign.center,
                    letterSpacing: 0.5,
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.only(bottom: 55),
                  child: CustomListView<PostListData>(
                      listOfData:
                          homeController.postModel.value.data?.data ?? [],
                      itemBuilder: (context, post, index) {
                        RxBool isLiked = (post.isLikesByAuthUser == 1).obs;
                        RxInt likesCount = (post.likes ?? 0).obs;
                        return Container(
                          padding: EdgeInsets.all(8),
                          width: MediaQuery.of(context).size.width,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      roundNetworkCacheImgWidget(
                                          imageUrl:
                                              post.postUserProfileImage ?? '',
                                          height: 29.dp,
                                          width: 29.dp,
                                          fit: BoxFit.contain),
                                      SizedBox(
                                        width: 15,
                                      ),
                                      AppText(
                                        text: post.postUserName ?? '',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16.dp,
                                        color: AppColors.black,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                  IconWidget(
                                    image: IconsAsset.moreHorizontal,
                                    height: 16.dp,
                                  )
                                ],
                              ),
                              SizedBox(
                                height: 5.dp,
                              ),
                              post.caption == null
                                  ? Container()
                                  : ReadMoreText(
                                      text: post.caption ?? '',
                                      maxLines: 3,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.dp,
                                      color: Colors.grey),
                              SizedBox(
                                height: 5.dp,
                              ),
                              squareNetworkCacheImgWidget(
                                imageUrl: post.media ?? '',
                                height: 290.dp,
                                width: MediaQuery.of(context).size.width,
                              ),
                              SizedBox(
                                height: 8.dp,
                              ),
                              Row(
                                children: [
                                  Obx(
                                    () => ActionIconInPost(
                                        icon: isLiked.value
                                            ? IconsAsset.favorite
                                            : IconsAsset.favoriteIcon,
                                        total:
                                            '${isLiked.value ? ((post.likes ?? 0) + 1) : (post.likes ?? 0)}',
                                        onTapIcon: () async {
                                          if (!await CheckInternetConnection()
                                              .internetAvailable()) {
                                            AppSnackBar.noInterNetSnackBar();
                                            return;
                                          }
                                          if (isLiked.value) {
                                            isLiked.value = false;
                                            likesCount.value--;
                                            post.isLikesByAuthUser = 0;
                                            homeController
                                                .disLikePostController(
                                                    postId: post.id ?? 0);
                                          } else {
                                            isLiked.value = true;
                                            likesCount.value++;
                                            post.isLikesByAuthUser = 1;
                                            homeController.likePostController(
                                                postId: post.id ?? 0);
                                          }
                                        },
                                        onTapTotal: () {
                                          homeController
                                              .getPostLikeListController(
                                                  postId: post.id ?? 0);
                                          _buildBottomLikeSheet(post.id ?? 0);
                                        }),
                                  ),
                                  SizedBox(
                                    width: 13.dp,
                                  ),
                                  ActionIconInPost(
                                      icon: IconsAsset.comments,
                                      total: '${post.comments ?? ''}',
                                      onTapIcon: () {
                                        homeController.getCommentController(
                                            page: 1, postId: post.id ?? 0);
                                        _buildBottomCommentSheet(post.id ?? 0);
                                      },
                                      onTapTotal: () {
                                        homeController.getCommentController(
                                            postId: post.id ?? 0);
                                        _buildBottomCommentSheet(post.id ?? 0);
                                      }),
                                  SizedBox(
                                    width: 13.dp,
                                  ),
                                  ActionIconInPost(
                                      icon: IconsAsset.share,
                                      total: '${post.shares ?? ''}',
                                      onTapIcon: () {
                                        // homeController.getCommentController(postId: post.id??0);
                                        // _buildBottomCommentSheet(post.id??0);
                                      },
                                      onTapTotal: () {
                                        // homeController.getCommentController(postId: post.id??0);
                                        // _buildBottomCommentSheet(post.id??0);
                                      }),
                                ],
                              )
                            ],
                          ),
                        );
                      }),
                )),
    );
  }

  _buildBottomCommentSheet(int postId) {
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
              text: 'Comments',
              fontSize: 16.dp,
              color: Colors.black,
              fontWeight: FontWeight.w700,
            )),
            Obx(
              () => homeController.isCommentLoading.value
                  ? loadingWidget()
                  : (homeController.commentListModel.value.data?.data ?? [])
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
                      : CustomListView<CommentListData>(
                          fetchMore: homeController.commentHasMoreData.value,
                          controller: _scrollController,
                          loader: Center(
                            child: CircularProgressIndicator(),
                          ),
                          listOfData: homeController
                                  .commentListModel.value.data?.data ??
                              [],
                          itemBuilder: (context, comment, index) {
                            RxBool isLiked =
                                (comment.isLikesByAuthUser == 1).obs;
                            RxInt likesCount = (comment.likes ?? 0).obs;

                            return Column(
                              children: [
                                Table(
                                  columnWidths: {
                                    0: FlexColumnWidth(1),
                                    1: FlexColumnWidth(8),
                                    2: FlexColumnWidth(1)
                                  },
                                  children: [
                                    TableRow(children: [
                                      roundNetworkCacheImgWidget(
                                          imageUrl: comment.profileImage ?? '',
                                          height: 29.dp,
                                          width: 29.dp,
                                          fit: BoxFit.contain),
                                      Padding(
                                        padding: EdgeInsets.only(left: 8.dp),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                AppText(
                                                  text: comment.name ?? '',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 14.dp.dp,
                                                ),
                                                SizedBox(
                                                  width: 5.dp,
                                                ),
                                                AppText(
                                                  text: '2d',
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 13,
                                                  color: Colors.grey,
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 5.dp,
                                            ),
                                            AppText(
                                              text: comment.text ?? '',
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14,
                                              color: Colors.grey,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Obx(
                                        () => Column(
                                          children: [
                                            MyRippleEffectWidget(
                                              onTap: () async {
                                                if (!await CheckInternetConnection()
                                                    .internetAvailable()) {
                                                  AppSnackBar
                                                      .noInterNetSnackBar();
                                                  return;
                                                }
                                                if (isLiked.value) {
                                                  isLiked.value = false;
                                                  likesCount.value--;
                                                  comment.isLikesByAuthUser = 0;
                                                  homeController
                                                      .disLikeCommentController(
                                                          commentId:
                                                              comment.id ?? 0);
                                                } else {
                                                  isLiked.value = true;
                                                  likesCount.value++;
                                                  comment.isLikesByAuthUser = 1;
                                                  homeController
                                                      .likeCommentController(
                                                          commentId:
                                                              comment.id ?? 0);
                                                }
                                              },
                                              child: IconWidget(
                                                image: isLiked.value
                                                    ? IconsAsset.favorite
                                                    : IconsAsset.favoriteIcon,
                                                height: 16.dp,
                                                width: 16.dp,
                                              ),
                                            ),
                                            AppText(
                                              text:
                                                  '${isLiked.value ? ((comment.likes ?? 0) + 1) : (comment.likes ?? 0)}',
                                              fontWeight: FontWeight.w400,
                                              fontSize: 16,
                                              color: Colors.grey,
                                            )
                                          ],
                                        ),
                                      )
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
            Spacer(),
            Table(
              columnWidths: {0: FlexColumnWidth(8), 1: FlexColumnWidth(2)},
              children: [
                TableRow(children: [
                  CustomTextField(
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 16),
                    hintText: "Comment",
                    controller: homeController.commentText,
                  ),
                  MyRippleEffectWidget(
                      onTap: () {
                        homeController.writeCommentController(postId: postId);
                      },
                      child: IconWidget(
                        image: IconsAsset.share,
                        width: 45.dp,
                      ))
                ])
              ],
            )
          ],
        ),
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

class ActionIconInPost extends StatelessWidget {
  final String icon;
  final String total;
  final Function onTapIcon;
  final Function onTapTotal;

  const ActionIconInPost({
    super.key,
    required this.icon,
    required this.total,
    required this.onTapIcon,
    required this.onTapTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconWidget(
          image: icon,
          onTap: () {
            onTapIcon();
          },
          height: 16.dp,
          width: 16.dp,
        ),
        SizedBox(
          height: 6.dp,
        ),
        MyRippleEffectWidget(
          onTap: () {
            onTapTotal();
          },
          child: AppText(
            text: total,
            fontWeight: FontWeight.w400,
            fontSize: 16,
            color: Colors.grey,
          ),
        )
      ],
    );
  }
}
