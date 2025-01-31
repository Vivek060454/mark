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
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import '../../helper/shared_preference.dart';
import '../../helper/snackbar_helper.dart';
import '../../model/home_banner_model.dart';
import '../../model/ou_model.dart';
import '../../utils/assets.dart';
import '../../utils/strings_utils.dart';
import '../../widgets/dot_wave.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/image _view_widget.dart';
import '../../widgets/network_cache_image_widget.dart';
import '../../widgets/post_coursel.dart';
import '../../widgets/tag_line_loader.dart';
import '../bottom_navigation_bar/bottom_navigation_screen.dart';
import '../mit/controller/mit_controller.dart';
import 'controller/home_controller.dart';
import 'package:shimmer/shimmer.dart';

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

  @override
  void initState() {
    super.initState();
    mitController.getRole();
    mitController.checkAndClearRlData();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeController.currentHeight.value =
          MediaQuery.of(context).size.height * 0.38;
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
        setState(() {
          homeController.currentHeight.value =
              MediaQuery.of(context).size.height * 0.38;
        });
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
  }

  Future<void> apiCall() async {
    await homeController.getPostController(page: 1);
    await homeController.getHomeBannerController();
    await homeController.getOuApi();
  }

  @override
  Widget build(BuildContext context) {
    final double minHeight = MediaQuery.of(context).size.height * 0.38;
    final double maxHeight = MediaQuery.of(context).size.height * 0.88;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: AppBar(
              elevation: 0,
              actions: const [MenuOption()],
              backgroundColor: AppColors.white,
              leadingWidth: homeController.currentHeight.value ==
                      MediaQuery.of(context).size.height * 0.88
                  ? MediaQuery.of(context).size.width * 0.15
                  : MediaQuery.of(context).size.width * 0.31,
              title: homeController.currentHeight.value ==
                      MediaQuery.of(context).size.height * 0.88
                  ? const Center(
                      child: HomeScoreCardDetail(
                      animatedContainer: true,
                    ))
                  : Container(),
              leading: homeController.currentHeight.value ==
                      MediaQuery.of(context).size.height * 0.88
                  ? AppSharedPreference.getRoleId == 2
                      ? const SizedBox()
                      : MyRippleEffectWidget(
                          onTap: () {
                            if (AppSharedPreference.getRoleId == 2) {
                              AppSnackBar.showSnackBar(
                                title: 'Error',
                                backgroundColor: AppColors.red,
                                message: "You don't have an access",
                              );
                              return;
                            }
                            homeController.caption.clear();
                            homeController.mediaFiles.clear();
                            showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      title: const DialogPost());
                                });
                            // _showCreatePostBottomSheet(context);
                          },
                          child: IconWidget(
                            padding: const EdgeInsets.all(4),
                            image: IconsAsset.editCircle,
                            height: 24.dp,
                            width: 24.dp,
                          ),
                        )
                  : (AppSharedPreference.getOuShortName == null ||
                          AppSharedPreference.getOuShortName == "")
                      ? Container()
                      : Obx(
                          () => homeController.isOuLoading.value
                              ? const SizedBox()
                              : Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: AppColors.markColor),
                                      borderRadius: BorderRadius.circular(6)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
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
                                            errorBuilder:
                                                (context, error, stackTrace) =>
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
                                      // SizedBox(
                                      //   width: 6.dp,
                                      // ),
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
      ),
      body: RefreshIndicator(
        onRefresh: apiCall,
        child: GestureDetector(
          onVerticalDragUpdate: (details) {
            setState(() {
              homeController.currentHeight.value -= details.delta.dy;
              if (homeController.currentHeight.value < minHeight) {
                homeController.currentHeight.value = minHeight;
              }
              if (homeController.currentHeight.value > maxHeight) {
                homeController.currentHeight.value = maxHeight;
              }
            });
          },
          onVerticalDragEnd: (details) {
            setState(() {
              if (homeController.currentHeight.value <
                  (maxHeight + minHeight) / 2) {
                homeController.currentHeight.value = minHeight;
              } else {
                homeController.currentHeight.value = maxHeight;
              }
            });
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
                  child: ScrollingContainerAnimation()),
              Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    height: MediaQuery.of(context).size.height * 0.4,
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
                                    height: MediaQuery.of(context).size.height *
                                        0.24,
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
                                  hideIndicator: 1,
                                  items: homeController.homeBannerModel.value
                                          .projectImages ??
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
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.24,
                                        size: size,
                                        image: image.file ?? '',
                                      ),
                                    );
                                  },
                                ),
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
                      if (homeController.currentHeight.value < minHeight) {
                        homeController.currentHeight.value = minHeight;
                      }
                      if (homeController.currentHeight.value > maxHeight) {
                        homeController.currentHeight.value = maxHeight;
                      }
                    });
                  },
                  onVerticalDragEnd: (details) {
                    setState(() {
                      if (homeController.currentHeight.value <
                          (maxHeight + minHeight) / 2) {
                        homeController.currentHeight.value = minHeight;
                      } else {
                        homeController.currentHeight.value = maxHeight;
                      }
                    });
                  },
                  child: Obx(
                    () => AnimatedContainer(
                        padding: const EdgeInsets.all(16),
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
                            const Center(
                                child:
                                    IconWidget(image: IconsAsset.sheetOpener)),
                            SizedBox(
                              height: 6.dp,
                            ),
                            AppText(
                              text: 'What’s new ?',
                              fontWeight: FontWeight.w600,
                              fontSize: 18.dp,
                              // fontFamily: AppString,
                              color: AppColors.blackTextColor,
                            ),
                            SizedBox(
                              height: 6.dp,
                            ),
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
                                              title: 'Error',
                                              backgroundColor: AppColors.red,
                                              message:
                                                  "You don't have an access",
                                            );
                                            return;
                                          }
                                          homeController.caption.clear();
                                          homeController.mediaFiles.clear();

                                          showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return AlertDialog(
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16.0),
                                                    ),
                                                    title: const DialogPost());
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
                                                    image:
                                                        IconsAsset.editCircle,
                                                    height: 34.dp,
                                                    width: 34.dp,
                                                  ),
                                                  SizedBox(
                                                    width: 8.dp,
                                                  ),
                                                  AppText(
                                                      text:
                                                          '| what’s in your mind',
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14.dp,
                                                      color: AppColors
                                                          .black1TextColor)
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: 8.dp,
                                            ),
                                          ],
                                        ),
                                      ),
                            Obx(() =>
                                // homeController.isPostLoading.value
                                //     ? loadingWidget()
                                //     :
                                (homeController.postModel.value.postData
                                                ?.data ??
                                            [])
                                        .isEmpty
                                    ? Center(
                                        child: AppText(
                                          text: 'No Data Found...',
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.dp,
                                          textAlign: TextAlign.center,
                                          letterSpacing: 0.5,
                                        ),
                                      )
                                    : Expanded(
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 55),
                                          child: CustomListView<PostListData>(
                                              scrollController: homeController
                                                          .currentHeight
                                                          .value ==
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.38
                                                  ? true
                                                  : false,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 2),
                                              fetchMore: homeController
                                                  .postHasMoreData.value,
                                              controller: _scrollController,
                                              // loader: const Center(
                                              //   child: CircularProgressIndicator(),
                                              // ),
                                              listOfData: homeController
                                                      .postModel
                                                      .value
                                                      .postData
                                                      ?.data ??
                                                  [],
                                              itemBuilder:
                                                  (context, post, index) {
                                                RxBool isLiked =
                                                    (post.isLikesByAuthUser ==
                                                            1)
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
                                                    // _buildBottomCommentSheet(
                                                    //     postId);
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
                                                    homeController
                                                        .getPostLikeListController(
                                                            page: 1,
                                                            postId: postId);
                                                    _buildBottomLikeSheet(
                                                        postId);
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
        ),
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
