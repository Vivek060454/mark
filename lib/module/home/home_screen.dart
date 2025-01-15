import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/post_like_list_model.dart';
import 'package:mark_app/model/post_list_model.dart';
import 'package:mark_app/module/home/widget/comment_widget.dart';
import 'package:mark_app/module/home/widget/crate_post_widget.dart';
import 'package:mark_app/module/home/widget/post_card_widget.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import '../../utils/assets.dart';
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
      appBar: AppBar(
        title: const Text('Home Screen'),
        actions: [
          ElevatedButton(
              onPressed: () {
                _showCreatePostBottomSheet(context);
              },
              child: const Text('Post'))
        ],
      ),
      // appBar:  CustomAppBar(
      //   title: "Home Screen",
      //
      // ),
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
                    HomeSummaryDetail()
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

class HomeSummaryDetail extends StatefulWidget {
  const HomeSummaryDetail({super.key});

  @override
  _HomeSummaryDetailState createState() => _HomeSummaryDetailState();
}

class _HomeSummaryDetailState extends State<HomeSummaryDetail>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _gradientAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat(); // Repeat the animation indefinitely

    _gradientAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.09,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
          ),
          child: CustomPaint(
              painter: BorderPainter(_gradientAnimation.value),
              child: DataHomeWidget()),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class DataHomeWidget extends StatelessWidget {
  const DataHomeWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // Center the row horizontally
          children: [
            _buildIconWithData('Active Users', '255', IconsAsset.usersTeam),
            _buildIconWithData(
                'Total Execution', '265', IconsAsset.totalExecution),
            _buildIconWithData('Active Teams', '255', IconsAsset.activeTeam),
          ],
        ),
      ),
    );
  }

  Padding _buildIconWithData(String title, String data, String icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        children: [
          IconWidget(image: icon),
          SizedBox(
            height: 2.dp,
          ),
          AppText(
            text: title,
            fontSize: 10.dp,
            fontWeight: FontWeight.w400,
            color: AppColors.blackTextColor,
          ),
          AppText(
            text: data,
            fontSize: 18.dp,
            fontWeight: FontWeight.w400,
            color: AppColors.blackTextColor,
          ),
        ],
      ),
    );
  }
}

class BorderPainter extends CustomPainter {
  final double progress;

  BorderPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..shader = SweepGradient(
        colors: [
          AppColors.primaryColor,
          AppColors.lightOrangeColor,
          AppColors.darkOrangeColor,
          AppColors.dashboardColor,
          AppColors.primaryColor, // Loop back to the start for smoothness
        ],
        stops: [
          0.0,
          0.25,
          0.5,
          0.75,
          1.0, // Ensure the colors loop seamlessly
        ],
        transform: GradientRotation(progress * 2 * 3.14159), // Smooth rotation
      ).createShader(Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: size.shortestSide / 2,
      ))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6; // Increased border width for better visibility

    final Rect rect = Rect.fromLTWH(
      2, // Adjust for border width
      2,
      size.width - 4,
      size.height - 4,
    );

    final RRect roundedRect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(20),
    );

    canvas.drawRRect(roundedRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
