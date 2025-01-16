import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/post_like_list_model.dart';
import 'package:mark_app/model/post_list_model.dart';
import 'package:mark_app/module/home/widget/comment_widget.dart';
import 'package:mark_app/module/home/widget/crate_post_widget.dart';
import 'package:mark_app/module/home/widget/home_summary_detail_widget.dart';
import 'package:mark_app/module/home/widget/post_card_widget.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import '../../utils/assets.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/icon_widget.dart';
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
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeController.currentHeight.value =
          MediaQuery.of(context).size.height * 0.36;
    });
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
    final double _minHeight = MediaQuery.of(context).size.height * 0.36;
    final double _maxHeight = MediaQuery.of(context).size.height * 0.88;

    return Scaffold(
      appBar: CustomAppBar(
        backGroundColor: AppColors.white,
        leadingWidth: homeController.currentHeight.value ==
                MediaQuery.of(context).size.height * 0.88
            ? null
            : MediaQuery.of(context).size.width * 0.28,
        titleWidget: homeController.currentHeight.value ==
                MediaQuery.of(context).size.height * 0.88
            ? Center(
                child: HomeScoreCardDetail(
                animatedContainer: true,
              ))
            : Container(),
        leading: homeController.currentHeight.value ==
                MediaQuery.of(context).size.height * 0.88
            ? IconWidget(
          padding: EdgeInsets.all(8),
                image: IconsAsset.editCircle,
                height: 24.dp,
                width: 24.dp,
              )
            : Container(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.markColor),
                    borderRadius: BorderRadius.circular(6)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconWidget(image: IconsAsset.favoriteIcon),
                    SizedBox(
                      width: 6.dp,
                    ),
                    AppText(
                      text: '600',
                      fontWeight: FontWeight.w600,
                      fontSize: 12.dp,
                    )
                  ],
                ),
              ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryColor,
                  AppColors.lightOrangeColor,
                  AppColors.darkOrangeColor,
                  AppColors.dashboardColor
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(16),
                height: MediaQuery.of(context).size.height * 0.4,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(32),
                        bottomRight: Radius.circular(32))),
                child: Column(
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height * 0.24,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                          color: AppColors.darkOrangeColor,
                          borderRadius: BorderRadius.circular(20)),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.025,
                    ),
                    const HomeScoreCardDetail()
                  ],
                ),
              )),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: GestureDetector(
              onVerticalDragUpdate: (details) {
                setState(() {
                  homeController.currentHeight.value -= details.delta.dy;
                  if (homeController.currentHeight.value < _minHeight) {
                    homeController.currentHeight.value = _minHeight;
                  }
                  if (homeController.currentHeight.value > _maxHeight) {
                    homeController.currentHeight.value = _maxHeight;
                  }
                });
              },
              onVerticalDragEnd: (details) {
                setState(() {
                  if (homeController.currentHeight.value <
                      (_maxHeight + _minHeight) / 2) {
                    homeController.currentHeight.value = _minHeight;
                  } else {
                    homeController.currentHeight.value = _maxHeight;
                  }
                });
              },
              child: Obx(
                () => AnimatedContainer(
                    padding: EdgeInsets.all(16),
                    duration: Duration(milliseconds: 300),
                    height: homeController.currentHeight.value,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                            child: IconWidget(image: IconsAsset.sheetOpener)),
                        SizedBox(
                          height: 6.dp,
                        ),
                        AppText(
                          text: 'What’s new ?',
                          fontWeight: FontWeight.w600,
                          fontSize: 16.dp,
                          color: AppColors.blackTextColor,
                        ),
                        SizedBox(
                          height: 6.dp,
                        ),
                        homeController.currentHeight.value ==
                                MediaQuery.of(context).size.height * 0.88
                            ? Container()
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: MediaQuery.of(context).size.width,
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                        color: AppColors.lightShadeGreyColor),
                                    child: Row(
                                      children: [
                                        IconWidget(
                                          image: IconsAsset.editCircle,
                                          height: 29.dp,
                                          width: 29.dp,
                                        ),
                                        SizedBox(
                                          width: 8.dp,
                                        ),
                                        AppText(
                                            text: '| what’s in your mind',
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14.dp,
                                            color: AppColors.black1TextColor)
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 8.dp,
                                  ),
                                ],
                              ),
                        Obx(() =>
                            // homeController.isPostLoading.value
                            //     ? loadingWidget()
                            //     :
                            (homeController.postModel.value.postData?.data ??
                                        [])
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
                                : Expanded(
                                    child: Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 55),
                                      child: CustomListView<PostListData>(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2),
                                          fetchMore: homeController
                                              .postHasMoreData.value,
                                          controller: _scrollController,
                                          loader: const Center(
                                            child: CircularProgressIndicator(),
                                          ),
                                          listOfData: homeController.postModel
                                                  .value.postData?.data ??
                                              [],
                                          itemBuilder: (context, post, index) {
                                            RxBool isLiked =
                                                (post.isLikesByAuthUser == 1)
                                                    .obs;
                                            RxInt likesCount =
                                                (post.likes ?? 0).obs;
                                            return PostCard(
                                              post: post,
                                              isLiked: isLiked,
                                              likesCount: likesCount,
                                              onLike: (postId) {
                                                homeController
                                                    .likePostController(
                                                        postId: postId);
                                              },
                                              onDislike: (postId) {
                                                homeController
                                                    .disLikePostController(
                                                        postId: postId);
                                              },
                                              onComments: (postId) {
                                                homeController
                                                    .getCommentController(
                                                        page: 1,
                                                        postId: postId);
                                                _buildBottomCommentSheet(
                                                    postId);
                                              },
                                              onShares: (postId) {},
                                              onLikesList: (postId) {
                                                homeController
                                                    .getPostLikeListController(
                                                        postId: postId);
                                                _buildBottomLikeSheet(postId);
                                              },
                                            );
                                          }),
                                    ),
                                  )),
                      ],
                    )),
              ),
            ),
          ),
        ],
      ),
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
                                            AppText(
                                              text: '2d',
                                              fontWeight: FontWeight.w400,
                                              fontSize: 13.dp,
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
