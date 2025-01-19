import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/post_like_list_model.dart';
import 'package:mark_app/model/post_list_model.dart';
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
import '../../model/home_banner_model.dart';
import '../../utils/assets.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/image _view_widget.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/network_cache_image_widget.dart';
import '../../widgets/post_coursel.dart';
import '../../widgets/tag_line_loader.dart';
import '../bottom_navigation_bar/bottom_navigation_screen.dart';
import '../mit/controller/mit_controller.dart';
import 'controller/home_controller.dart';
import 'widget/center_home_animated.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final HomeController homeController = Get.put(HomeController());
  final ScrollController _scrollController = ScrollController();
  final GlobalKey appBarKey = GlobalKey();
  OverlayEntry? _overlayEntry;
  final MitController mitController = Get.put(MitController());

  @override
  void initState() {
    super.initState();
    mitController.getRole();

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
    await homeController.getHomeBannerController();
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

  void _toggleMenu() {
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    } else {
      _showOverlayMenu();
    }
  }

  void _showOverlayMenu() {
    if (appBarKey.currentContext == null) {
      debugPrint("AppBar key context is null. Cannot show overlay menu.");
      return;
    }

    RenderBox renderBox =
        appBarKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
            top: position.dy + 50, right: 15, child: MenuOption());
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  @override
  void dispose() {
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double _minHeight = MediaQuery.of(context).size.height * 0.36;
    final double _maxHeight = MediaQuery.of(context).size.height * 0.88;

    return Scaffold(
      appBar: AppBar(
        // key: appBarKey,
        elevation: 0,
        actions: [
          MenuOption()
          // MyRippleEffectWidget(
          //   onTap: _toggleMenu,
          //   child: Padding(
          //     padding: const EdgeInsets.only(right: 8),
          //     child: Center(
          //       child: ClipRRect(
          //         borderRadius: BorderRadius.circular(130.dp),
          //         child: Image.file(
          //           File(AppSharedPreference.getOfflineProfileImage ?? ''),
          //           height: 32.dp,
          //           width: 32.dp,
          //           errorBuilder: (context, error, stackTrace) =>
          //               roundNetworkCacheImgWidget(
          //             imageUrl: AppSharedPreference.getOnlineProfileImage ?? '',
          //             height: 32.dp,
          //             width: 32.dp,
          //           ),
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
          // IconWidget(
          //   padding: EdgeInsets.all(8),
          //   image: IconsAsset.favoriteIcon,
          //   height: 22.dp,
          //   width: 22.dp,
          //   onTap: _toggleMenu
          // )
        ],
        backgroundColor: AppColors.white,
        leadingWidth: homeController.currentHeight.value ==
                MediaQuery.of(context).size.height * 0.88
            ? MediaQuery.of(context).size.width * 0.15
            : MediaQuery.of(context).size.width * 0.28,
        title: homeController.currentHeight.value ==
                MediaQuery.of(context).size.height * 0.88
            ? Center(
                child: HomeScoreCardDetail(
                animatedContainer: true,
              ))
            : Container(),
        leading: homeController.currentHeight.value ==
                MediaQuery.of(context).size.height * 0.88
            ? MyRippleEffectWidget(
                onTap: () {
                  _showCreatePostBottomSheet(context);
                },
                child: IconWidget(
                  padding: EdgeInsets.all(8),
                  image: IconsAsset.editCircle,
                  height: 24.dp,
                  width: 24.dp,
                ),
              )
            : (AppSharedPreference.getOuShortName == null ||
                    AppSharedPreference.getOuShortName == "")
                ? Container()
                : Container(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        border: Border.all(color: AppColors.markColor),
                        borderRadius: BorderRadius.circular(6)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(130.dp),
                            child: Image.file(
                              File(AppSharedPreference.getOfflineOuImage ?? ''),
                              height: 32.dp,
                              width: 32.dp,
                              errorBuilder: (context, error, stackTrace) =>
                                  squareNetworkCacheImgWidget(
                                imageUrl:
                                    AppSharedPreference.getOnlineOuImage ?? '',
                                height: 32.dp,
                                width: 32.dp,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 6.dp,
                        ),
                        AppText(
                          text: AppSharedPreference.getOuShortName ?? '',
                          fontWeight: FontWeight.w600,
                          fontSize: 12.dp,
                          color: AppColors.black,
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
            child: Center(
              child: Container(
                margin: EdgeInsets.all(8),
                width: MediaQuery.of(context).size.width * 0.99,
                height: MediaQuery.of(context).size.height * 0.1,
                alignment: Alignment.center,
                // Center the content inside the container
                // decoration: BoxDecoration(
                //   color: Colors.white, // Background color of the container
                //   borderRadius: BorderRadius.circular(12), // Optional: Rounded corners
                //   boxShadow: [ // Optional: Shadow effect for the container
                //     BoxShadow(
                //       color: Colors.black26,
                //       blurRadius: 5,
                //       offset: Offset(0, 2),
                //     ),
                //   ],
                // ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  // Center the content horizontally
                  crossAxisAlignment: CrossAxisAlignment.center,
                  // Center the content vertically
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: AppText(
                        text: 'Take action now ',
                        fontWeight: FontWeight.w400,
                        fontSize: 22.dp,
                        fontFamily: 'AmbridgeDemoRegular',
                        color: AppColors.white,
                      ),
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 13, vertical: 11),
                      margin:
                          EdgeInsets.symmetric(horizontal: 13, vertical: 16),
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(90)),
                      child: Center(
                        child: AppText(
                          text: 'Execution',
                          fontWeight: FontWeight.w600,
                          fontSize: 16.dp,
                          color: AppColors.primaryColor1,
                        ),
                      ),
                    )
                  ],
                ),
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
                    Obx(
                      () => homeController.isBannerLoading.value
                          ? Shimmer.fromColors(
                              baseColor: Colors.orange[300]!,
                              highlightColor: Colors.orange[100]!,
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.24,
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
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
                            : MyRippleEffectWidget(
                                onTap: () {
                                  _showCreatePostBottomSheet(context);
                                },
                                child: Column(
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
                              ),
                        Obx(() =>
                            // homeController.isPostLoading.value
                            //     ? loadingWidget()
                            //     :
                            (homeController.postModel.value.postData?.data ??
                                        [])
                                    .isEmpty
                                ? CircularLoader()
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
                                          // loader: const Center(
                                          //   child: CircularProgressIndicator(),
                                          // ),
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
                                                        page: 1,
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

          // AnimationHomePage()
          // Positioned(
          //
          //     // top:  MediaQuery.of(context).size.height * 0.4,
          //     child:
          //
          //   // Container(
          //   //   height:  MediaQuery.of(context).size.height * 0.1,
          //   //   child: Column(
          //   //     children: [
          //   //       Container(
          //   //         height:  MediaQuery.of(context).size.height * 0.1,
          //   //         child: AppText(text: 'heloo'),
          //   //       ),
          //   //       Container(
          //   //         height:  MediaQuery.of(context).size.height * 0.1,
          //   //         child: AppText(text: 'heloo'),
          //   //       ),
          //   //       Container(
          //   //         height:  MediaQuery.of(context).size.height * 0.1,
          //   //         child: AppText(text: 'heloo'),
          //   //       )
          //   //     ],
          //   //   ),
          //   // )
          // ),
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
