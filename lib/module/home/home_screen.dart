import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/post_list_model.dart';
import 'package:mark_app/module/home/service/home_service.dart';
import 'package:mark_app/module/home/widget/center_home_animated.dart';
import 'package:mark_app/module/home/widget/comment_widget.dart';
import 'package:mark_app/module/home/widget/crate_post_widget.dart';
import 'package:mark_app/module/home/widget/home_summary_detail_widget.dart';
import 'package:mark_app/module/home/widget/menu_option_widget.dart';
import 'package:mark_app/module/home/widget/post_card_widget.dart';
import 'package:mark_app/module/home/widget/post_like_widget.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import '../../helper/shared_preference.dart';
import '../../helper/snackbar_helper.dart';
import '../../model/home_banner_model.dart';
import '../../utils/assets.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/image _view_widget.dart';
import '../../widgets/network_cache_image_widget.dart';
import '../../widgets/post_coursel.dart';
import '../bottom_navigation_bar/bottom_navigation_screen.dart';
import '../mit/controller/mit_controller.dart';
import 'controller/home_controller.dart';
import 'package:shimmer/shimmer.dart';

import 'controller/type_animation_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final HomeController homeController = Get.find();
  final MitController mitController = Get.find();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey appBarKey = GlobalKey();
  final TypingController typingController = Get.put(TypingController());

  @override
  void initState() {
    super.initState();
    mitController.getRole();
    mitController.checkAndClearRlData();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeController.currentHeight.value =
          MediaQuery.of(context).size.height * 0.39;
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
      if (_scrollController.position.pixels <=
          _scrollController.position.minScrollExtent) {
        // setState(() {
        homeController.currentHeight.value =
            MediaQuery.of(context).size.height * 0.39;
        // });
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
  }

  Future<void> apiCall() async {
    await homeController.getPostController(page: 1);
    await homeController.getHomeBannerController();
    await homeController.getOuApi();
    await homeController.getScoreCardController(0, '', showLoading: true);
  }

  @override
  Widget build(BuildContext context) {
    final double minHeight = MediaQuery.of(context).size.height * 0.39;
    final double maxHeight = MediaQuery.of(context).size.height * 0.88;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
          preferredSize:
              Size.fromHeight(MediaQuery.of(context).size.height * 0.07),
          child: Obx(
            () => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: AppBar(
                  elevation: 0,
                  actions: const [MenuOption()],
                  backgroundColor: AppColors.white,
                  leadingWidth: homeController.currentHeight.value ==
                          MediaQuery.of(context).size.height * 0.88
                      ? MediaQuery.of(context).size.width * 0.15
                      : MediaQuery.of(context).size.width * 0.3,
                  title: homeController.currentHeight.value ==
                          MediaQuery.of(context).size.height * 0.88
                      ? Center(
                          child: HomeScoreCardDetail(
                          animatedContainer: true,
                        ))
                      : Container(),
                  leading: homeController.currentHeight.value ==
                          MediaQuery.of(context).size.height * 0.88
                      ? AppSharedPreference.getRoleId == 2
                          ? const SizedBox()
                          : const SizedBox()
                      // MyRippleEffectWidget(
                      //             onTap: () {
                      //               homeController.caption.clear();
                      //               homeController.mediaFiles.clear();
                      //               showDialog(
                      //                   barrierColor: AppColors.black.withOpacity(0.8),
                      //
                      //                   context: context,
                      //                   builder: (BuildContext context) {
                      //                     return Dialog(
                      //                         shape: RoundedRectangleBorder(
                      //                           borderRadius: BorderRadius.circular(16.0),
                      //                         ),
                      //                         child: const DialogPost());
                      //                   });
                      //               // _showCreatePostBottomSheet(context);
                      //             },
                      //             child: IconWidget(
                      //               padding: const EdgeInsets.all(4),
                      //               image: IconsAsset.editCircle,
                      //               height: 24.dp,
                      //               width: 24.dp,
                      //             ),
                      //           )
                      : (AppSharedPreference.getOuShortName == null ||
                              AppSharedPreference.getOuShortName == "")
                          ? Container()
                          : Obx(
                              () => homeController.isOuLoading.value
                                  ? const SizedBox()
                                  : Container(
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.07,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 0),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2, vertical: 8),
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                              color: AppColors.red, width: 2),
                                          borderRadius:
                                              BorderRadius.circular(6)),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Center(
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(130.dp),
                                              child: Image.file(
                                                File(AppSharedPreference
                                                        .getOfflineOuImage ??
                                                    ''),
                                                height: 19.dp,
                                                width: 19.dp,
                                                errorBuilder: (context, error,
                                                        stackTrace) =>
                                                    squareNetworkCacheImgWidget(
                                                  imageUrl: AppSharedPreference
                                                          .getOnlineOuImage ??
                                                      '',
                                                  height: 22.dp,
                                                  width: 22.dp,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 4.dp,
                                          ),
                                          AppText(
                                            text: AppSharedPreference
                                                    .getOuShortName ??
                                                '',
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12.dp,
                                            color: AppColors.black,
                                          )
                                        ],
                                      ),
                                    ),
                            )),
            ),
          )),
      body: GestureDetector(
        onVerticalDragUpdate: (details) {
          homeController.currentHeight.value -=
              details.delta.dy * 20; // More sensitive to small drags
          homeController.currentHeight.value =
              homeController.currentHeight.value.clamp(minHeight, maxHeight);
          _scrollController.jumpTo(1.0);
        },
        onVerticalDragEnd: (details) {
          double midPoint = minHeight + (maxHeight - minHeight) * 0.1;
          if (homeController.currentHeight.value < midPoint) {
            homeController.currentHeight.value = minHeight;
          } else {
            homeController.currentHeight.value = maxHeight;
          }
        },
        child: Stack(
          children: [
            Container(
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
            Positioned(
                top: MediaQuery.of(context).size.height * 0.4,
                child: const ScrollingContainerAnimation()),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(16),
                height: MediaQuery.of(context).size.height * 0.41,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(32),
                        bottomRight: Radius.circular(32))),
                child: Column(
                  children: [
                    Obx(
                      () => homeController.isBannerLoading.value
                          ? Shimmer.fromColors(
                              baseColor: Colors.orange[300]!,
                              highlightColor: Colors.orange[100]!,
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.24,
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
                            )
                          : ProductDetailCoursel<ProjectImage>(
                              aspectRatio:
                                  MediaQuery.of(context).size.width > 500
                                      ? 21 / 9
                                      : 16 / 9,
                              hideIndicator: 1,
                              items: homeController
                                      .homeBannerModel.value.projectImages ??
                                  [],
                              itemBuilder: (context, image, index) {
                                final size = MediaQuery.of(context).size;

                                return MyRippleEffectWidget(
                                  onTap: () {
                                    selectedTab.value = 4;
                                    // Get.toNamed(Routes.bottomNavigationScreen,);
                                  },
                                  child: ImageView(
                                    borderRadius: 20,
                                    height: MediaQuery.of(context).size.height *
                                        0.24,
                                    size: size,
                                    image: image.file ?? '',
                                  ),
                                );
                              },
                            ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.02,
                    ),
                    const HomeScoreCardDetail()
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: -3,
              left: 0,
              right: 0,
              child: GestureDetector(
                onVerticalDragUpdate: (details) {
                  homeController.currentHeight.value -= details.delta.dy * 20;
                  homeController.currentHeight.value = homeController
                      .currentHeight.value
                      .clamp(minHeight, maxHeight);
                  _scrollController.jumpTo(1.0);
                },
                onVerticalDragEnd: (details) {
                  double midPoint = minHeight + (maxHeight - minHeight) * 0.1;
                  if (homeController.currentHeight.value < midPoint) {
                    homeController.currentHeight.value = minHeight;
                  } else {
                    homeController.currentHeight.value = maxHeight;
                  }
                },
                child: Obx(
                  () => AnimatedContainer(
                      padding:
                          const EdgeInsets.only(top: 16, left: 16, right: 16),
                      duration: const Duration(milliseconds: 300),
                      height: homeController.currentHeight.value,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(32),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // const Center(child: IconWidget(image: IconsAsset.sheetOpener)),
                          SizedBox(
                            height: 6.dp,
                          ),
                          homeController.currentHeight.value ==
                                  MediaQuery.of(context).size.height * 0.88
                              ? AppText(
                                  text: AppString().whatNew,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18.dp,
                                  // fontFamily: AppString,
                                  color: AppColors.blackTextColor,
                                )
                              : Container(),
                          // SizedBox(
                          //   height: 6.dp,
                          // ),
                          homeController.currentHeight.value ==
                                  MediaQuery.of(context).size.height * 0.88
                              ? Container()
                              : AppSharedPreference.getRoleId == 2
                                  ? const SizedBox()
                                  : MyRippleEffectWidget(
                                      onTap: () {
                                        if (AppSharedPreference.getRoleId ==
                                            2) {
                                          AppSnackBar.showSnackBar(
                                              title: AppString().errorWord,
                                              message: AppString()
                                                  .youDonHaveAnAccess);
                                          return;
                                        }
                                        homeController.caption.clear();
                                        homeController.mediaFiles.clear();

                                        showDialog(
                                            barrierColor: AppColors.black
                                                .withOpacity(0.8),
                                            context: context,
                                            builder: (BuildContext context) {
                                              return Dialog(
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16.0),
                                                  ),
                                                  child: const DialogPost());
                                            });
                                        // Get.toNamed(Routes.postGalleryScreen);

                                        // Get.toNamed(Routes.createPostBottomSheet);

                                        // _showCreatePostBottomSheet(context);
                                      },
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: MediaQuery.of(context)
                                                .size
                                                .width,
                                            padding: const EdgeInsets.all(8),
                                            decoration: const BoxDecoration(
                                                color: AppColors
                                                    .lightShadeGreyColor),
                                            child: Row(
                                              children: [
                                                IconWidget(
                                                  image: IconsAsset.editCircle,
                                                  height: 34.dp,
                                                  width: 34.dp,
                                                ),
                                                SizedBox(
                                                  width: 8.dp,
                                                ),

                                                AppText(
                                                    text:
                                                        '| ${typingController.displayedText.value}',
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14.dp,
                                                    color: AppColors
                                                        .black1TextColor)
                                                // AppText(
                                                //     text: '| ${AppString().whatOnYourMind}',
                                                //     fontWeight: FontWeight.w400,
                                                //     fontSize: 14.dp,
                                                //     color: AppColors.black1TextColor)
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: 8.dp,
                                          ),
                                        ],
                                      ),
                                    ),
                          Obx(() => homeController.isLoadingOncePost.value
                              ? CircularLoader()
                              : (homeController
                                              .postModel.value.postData?.data ??
                                          [])
                                      .isEmpty
                                  ? Center(
                                      child: AppText(
                                        text: AppString().noDataFound,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 16.dp,
                                        textAlign: TextAlign.center,
                                        letterSpacing: 0.5,
                                      ),
                                    )
                                  : Expanded(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 0),
                                        child: CustomListView<PostListData>(
                                            scrollController: homeController
                                                        .currentHeight.value ==
                                                    MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.39
                                                ? true
                                                : false,
                                            padding: const EdgeInsets.only(
                                                bottom: 55, left: 2, right: 2),
                                            fetchMore: homeController
                                                .postHasMoreData.value,
                                            controller: _scrollController,
                                            // loader: const Center(
                                            //   child: CircularProgressIndicator(),
                                            // ),
                                            listOfData: homeController.postModel
                                                    .value.postData?.data ??
                                                [],
                                            itemBuilder:
                                                (context, post, index) {
                                              RxBool isLiked =
                                                  (post.isLikesByAuthUser == 1)
                                                      .obs;
                                              RxInt likesCount =
                                                  (post.likes ?? 0).obs;
                                              RxInt shareCount =
                                                  (post.shares ?? 0).obs;

                                              return PostCard(
                                                post: post,
                                                isLiked: isLiked,
                                                likesCount: likesCount,
                                                shareCount: shareCount,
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
                                                  // homeController
                                                  //     .getCommentController(
                                                  //         page: 1,
                                                  //         postId: postId);
                                                  // _buildBottomCommentSheet(
                                                  //     postId, post);
                                                },
                                                onShares: (postId) {
                                                  homeController
                                                      .sharePostController(
                                                          postId: postId);
                                                  downloadAndShareImage(
                                                      post.media?[0] ?? '',
                                                      post.caption ?? '',
                                                      post.postUrl ?? '');
                                                },
                                                onLikesList: (postId) {
                                                  // homeController
                                                  //     .getPostLikeListController(
                                                  //         page: 1,
                                                  //         postId: postId);
                                                  // _buildBottomLikeSheet(postId);
                                                },
                                              );
                                            }),
                                      ),
                                    )),
                          // SizedBox(
                          //   height: 46.dp,
                          // ),
                        ],
                      )),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildBottomCommentSheet(int postId, PostListData post) {
    return Get.bottomSheet(
      CommentWidget(
        post: post,
        postId: postId,
        postType: 1,
      ),
      isScrollControlled: true,
    );
  }

  _buildBottomLikeSheet(int postId) {
    return Get.bottomSheet(
      PostLikeWidget(
        postId: postId,
      ),
      isScrollControlled: true,
    );
  }
}

class CircularMenu extends StatelessWidget {
  final Animation<double> degOneTranslationAnimation;
  final Animation<double> degTwoTranslationAnimation;
  final Animation<double> degThreeTranslationAnimation;
  final Animation<double> rotationAnimation;

  const CircularMenu({
    super.key,
    required this.degOneTranslationAnimation,
    required this.degTwoTranslationAnimation,
    required this.degThreeTranslationAnimation,
    required this.rotationAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircularMenuIcon(
          degree: 180,
          // Left from top-right corner
          animationValue: degOneTranslationAnimation.value,
          rotationValue: rotationAnimation.value,
          color: Colors.blue,
          icon: Icons.favorite,
        ),
        CircularMenuIcon(
          degree: 135,
          // Diagonal bottom-left
          animationValue: degTwoTranslationAnimation.value,
          rotationValue: rotationAnimation.value,
          color: Colors.green,
          icon: Icons.camera_alt,
        ),
        CircularMenuIcon(
          degree: 90,
          // Straight down
          animationValue: degThreeTranslationAnimation.value,
          rotationValue: rotationAnimation.value,
          color: Colors.orange,
          icon: Icons.settings,
        ),
      ],
    );
  }
}

class CircularMenuIcon extends StatelessWidget {
  final double degree;
  final double animationValue;
  final double rotationValue;
  final Color color;
  final IconData icon;

  const CircularMenuIcon({
    super.key,
    required this.degree,
    required this.animationValue,
    required this.rotationValue,
    required this.color,
    required this.icon,
  });

  double getRadiansFromDegree(double degree) {
    return degree * (pi / 180);
  }

  @override
  Widget build(BuildContext context) {
    final double radius = 130.0 * animationValue; // Adjust radius as needed

    return Transform.translate(
      offset: Offset(
        radius * cos(getRadiansFromDegree(degree)), // X-axis
        radius * sin(getRadiansFromDegree(degree)), // Y-axis
      ),
      child: Transform.rotate(
        angle: getRadiansFromDegree(rotationValue),
        child: CircleAvatar(
          radius: 25, // Adjust size as needed
          backgroundColor: color,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
