import 'dart:async';
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/home/post_detail.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:readmore/readmore.dart';

import '../../../helper/check_internet_connection.dart';
import '../../../helper/number_formatter.dart';
import '../../../helper/snackbar_helper.dart';
import '../../../model/post_list_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/image _view_widget.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../controller/home_controller.dart';
import 'action_icon_post_widget.dart';
import 'crate_post_widget.dart';

class PostCard extends StatelessWidget {
  final PostListData post;
  final RxBool isLiked;
  final RxInt likesCount;
  final RxInt shareCount;
  final Function(int) onLike;
  final Function(int) onDislike;
  final Function(int) onComments;
  final Function(int) onShares;
  final Function(int) onLikesList;

  const PostCard({
    super.key,
    required this.post,
    required this.isLiked,
    required this.likesCount,
    required this.onLike,
    required this.onDislike,
    required this.onComments,
    required this.onShares,
    required this.onLikesList, required this.shareCount,
  });

  @override
  Widget build(BuildContext context) {
    return MyRippleEffectWidget(
      onTap: (){
        Get.to(
            PostDetailScreen(
              isNavigatedFromExecution: false,
              postId: post.id ?? 0,
              post: post, postType: 1,

            ));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
        margin: const EdgeInsets.symmetric(vertical: 11),
        width: MediaQuery
            .of(context)
            .size
            .width,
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
            BoxShadow(
              color: AppColors.boxShadeGreyColor,
              spreadRadius: 1,
              blurRadius: 2,
              offset: Offset(0, -1),
            ),
            BoxShadow(
              color: AppColors.boxShadeGreyColor,
              spreadRadius: 1,
              blurRadius: 2,
              offset: Offset(1, 0),
            ),
            BoxShadow(
              color: AppColors.boxShadeGreyColor,
              spreadRadius: 1,
              blurRadius: 2,
              offset: Offset(-1, 0),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),

            // ReadMoreText(
            //   text: post.caption!,
            //   maxLines: 3,
            //   fontWeight: FontWeight.w400,
            //   fontSize: 14.dp,
            //   color: Colors.grey,
            // ),
            SizedBox(height: 5.dp),

            ReadMoreText(
              post.caption ?? '',
              trimMode: TrimMode.Line,
              trimLines: 2,
              postDataTextStyle: TextStyle(fontSize: 14.dp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.blackTextColor),
              preDataTextStyle: TextStyle(fontSize: 14.dp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.blackTextColor),
              colorClickableText: Colors.pink,
              trimCollapsedText: AppString().showMore,
              trimExpandedText: AppString().showLess,
              moreStyle: TextStyle(fontSize: 11.dp,
                  fontWeight: FontWeight.w400,
                  color: Colors.blue),
              lessStyle: TextStyle(fontSize: 11.dp,
                  fontWeight: FontWeight.w400,
                  color: Colors.blue),
            ),
            SizedBox(height: 8.dp),
            if (post.caption != null)
              (post.mediaType == 1 || (post.media?.isEmpty ?? true))
                  ? Container()
                  : MyRippleEffectWidget(
                onTap: () async {
                  // onComments(post.id ?? 0);
                  if (!await CheckInternetConnection().internetAvailable()) {
                    AppSnackBar.noInterNetSnackBar();
                    return;
                  }
                  Get.to(
                    PostDetailScreen(
                      isNavigatedFromExecution: false,
                      postId: post.id ?? 0,
                      post: post, postType: 1,

                    ),

                  );

                  // showDialog(
                  //     context: context,
                  //     builder: (BuildContext context) {
                  //       return AlertDialog(
                  //           // backgroundColor: AppColors.black.withOpacity(0.8),
                  //           shape: RoundedRectangleBorder(
                  //             borderRadius: BorderRadius.circular(16.0),
                  //           ),
                  //           title: SizedBox(
                  //             height: MediaQuery.of(context).size.height * 0.7,
                  //             child: Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               children: [
                  //                 Align(
                  //                     alignment: Alignment.topRight,
                  //                     child: GestureDetector(
                  //                         onTap: () => Navigator.pop(context),
                  //                         child: const IconWidget(
                  //                             image: IconsAsset.cancel))),
                  //                 SizedBox(
                  //                   height: 10.dp,
                  //                 ),
                  //                 ProductDetailCoursel<String?>(
                  //                   aspectRatio: 6 / 9,
                  //                   items: post.media ?? [],
                  //                   itemBuilder: (context, image, index) {
                  //                     return ImageView(
                  //                       // height: 400.dp,
                  //                       size: size,
                  //                       image: image ?? '',
                  //                     );
                  //                   },
                  //                 ),
                  //               ],
                  //             ),
                  //           ));
                  //     });
                },
                child: MediaGrid(mediaUrls: post.media ?? []),

                // ProductDetailCoursel<String?>(
                //             aspectRatio: 9/9,
                //     items: post.media ?? [],
                //     itemBuilder: (context, image, index) {
                //       return ImageView(
                //         // height: 400.dp,
                //         size: size,
                //         image: image??'',
                //       );
                //     },
                //   ),
              ),

            // squareNetworkCacheImgWidget(
            //   imageUrl: post.media ?? '',
            //   height: 290.dp,
            //   width: MediaQuery.of(context).size.width,
            // ),

            SizedBox(height: 8.dp),
            _buildActions(context),
            SizedBox(height: 8.dp),

            CommentAnimation(comments: post.comment ?? [],)

          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: [
            roundNetworkCacheImgWidget(
              imageUrl: post.postUserProfileImage ?? '',
              height: 30.dp,
              width: 30.dp,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 15.dp),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.45,

              child: AppText(
                text: post.postUserName ?? '',
                fontWeight: FontWeight.w700,
                fontSize: 16.dp,
                color: AppColors.black,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        Row(
          children: [
            post.isTccc == 1
                ? IconWidget(
              borderRadius: 90,
              padding: const EdgeInsets.all(8),
              backgroundColor: AppColors.primaryColor1,
              image: IconsAsset.pin,
              height: 16.dp,
            )
                : Container(),

            Tooltip(
                message: AppString().moreOptions, // Tooltip message
                child: post.isUserPost == 1
                    ? PopupMenuButton<String>(
                  shape: CustomPopupShape(),
                  offset: const Offset(0, 44),
                  onSelected: (option) => _onMenuOptionSelected(option,context),
                  itemBuilder: (BuildContext context) {
                    return [



                      PopupMenuItem<String>(
                        value: AppString().edit,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const IconWidget(image: IconsAsset.edit1),
                            SizedBox(
                              width: 15.dp,
                            ),
                            AppText(
                                text: AppString().edit,
                                fontSize: 12.dp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.bottomTextColor),
                          ],
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: AppString().delete,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const IconWidget(image: IconsAsset.delete),
                            SizedBox(
                              width: 15.dp,
                            ),
                            AppText(
                              text: AppString().delete,
                              fontSize: 12.dp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.bottomTextColor,
                            ),
                          ],
                        ),
                      ),
                    ];
                  },
                  icon: const Icon(Icons.more_vert), // Menu icon
                ) : PopupMenuButton<String>(
                  shape: CustomPopupShape(),
                  offset: const Offset(0, 44),
                  onSelected: (option) => _onMenuOptionSelected(option,context),
                  itemBuilder: (BuildContext context) {
                    return [


                   PopupMenuItem<String>(
                        value: AppString().report,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const IconWidget(image: IconsAsset.report),
                            SizedBox(
                              width: 15.dp,
                            ),
                            AppText(
                                text: AppString().report,
                                fontSize: 12.dp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.bottomTextColor),
                          ],
                        ),
                      ),
                    ];
                  },
                  icon: const Icon(Icons.more_vert), // Menu icon
                ),
            ),
            // IconWidget(
            //   image: IconsAsset.more,
            //   height: 16.dp,
            // ),
          ],
        ),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
     // likesCount.value = isLiked.value ? likesCount.value + 2 : likesCount.value ;
    return Row(
      children: [
        Obx(
              () =>
              ActionIconInPost(
                height: 19.dp,
                width: 19.dp,
                favoriteIcon: isLiked.value ? true : false,
                icon: isLiked.value ? IconsAsset.favorite : IconsAsset
                    .fav,
                total: (likesCount.value) > 0 ? NumberFormatter().formatNumber(
                    likesCount.value) : '0',
                // NumberFormatter().formatNumber(likesCount.value),
                onTapIcon: () async {
                  if (!await CheckInternetConnection().internetAvailable()) {
                    AppSnackBar.noInterNetSnackBar();
                    return;
                  }
                  if (isLiked.value) {
                    isLiked.value = false;
                     likesCount.value--;
                     post.likes=(post.likes!-1);
                    post.isLikesByAuthUser = 0;
                    onDislike(post.id ?? 0);
                  } else {
                    isLiked.value = true;
                     likesCount.value++;
                    post.likes=(post.likes!+1);
                    post.isLikesByAuthUser = 1;
                    onLike(post.id ?? 0);
                  }
                },
                onTapTotal: () async {
                  if (!await CheckInternetConnection().internetAvailable()) {
                    AppSnackBar.noInterNetSnackBar();
                    return;
                  }
                  onLikesList(post.id ?? 0);
                },
              ),
        ),
        SizedBox(width: 13.dp),
        ActionIconInPost(
          height: 19.dp,
          width: 19.dp,
          icon: IconsAsset.commentsNew,
          total: (post.comments ?? 0) > 0 ? NumberFormatter().formatNumber(
              post.comments ?? 0) : '0',
          onTapIcon: () async {
            if (!await CheckInternetConnection().internetAvailable()) {
              AppSnackBar.noInterNetSnackBar();
              return;
            }

            onComments(post.id ?? 0);
          },
          onTapTotal: () async {
            if (!await CheckInternetConnection().internetAvailable()) {
              AppSnackBar.noInterNetSnackBar();
              return;
            }
            onComments(post.id ?? 0);
          },
        ),
        SizedBox(width: 13.dp),
       Obx(()=> ActionIconInPost(
         height: 19.dp,
         width: 19.dp,
         icon: IconsAsset.shareNew,
         total: (shareCount.value ?? 0) > 0 ? NumberFormatter().formatNumber(
             shareCount.value ?? 0) : '0',
         onTapIcon: () async {
           if (!await CheckInternetConnection().internetAvailable()) {
             AppSnackBar.noInterNetSnackBar();
             return;
           }
           onShares(post.id ?? 0);
           shareCount.value++;
           post.shares=post.shares!+1;
         },
         onTapTotal: () async {
           if (!await CheckInternetConnection().internetAvailable()) {
             AppSnackBar.noInterNetSnackBar();
             return;
           }
           onShares(post.id ?? 0);
           shareCount.value++;
           post.shares=post.shares!+1;
         },
       ),)
      ],
    );
  }

  void _onMenuOptionSelected(String option,context) {
    final HomeController homeController = Get.find();

    if (option == AppString().edit) {
      showDialog(
          barrierDismissible: false,

          context: context,
          builder: (BuildContext context) {
            return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child:  DialogPost(existingPost:post));
          });
      // homeController.deletePostController(postId: post.id ?? 0);
    }
    if (option == AppString().delete) {
      homeController.deletePostController(postId: post.id ?? 0);
    }
    else if (option == AppString().report) {
      homeController.reportPostController(postId: post.id ?? 0);
    } else {}
  }
}


class CommentAnimation extends StatefulWidget {
  final List<PostComment> comments;

  const CommentAnimation({super.key, required this.comments});

  @override
  State<CommentAnimation> createState() => _CommentAnimationState();
}

class _CommentAnimationState extends State<CommentAnimation> {
  final ScrollController _scrollController = ScrollController();
  Timer? _timer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    if (widget.comments.isNotEmpty) {
      _startAutoScroll();
    }
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (!mounted) return; // Prevent scrolling if widget is unmounted

      if (_currentIndex < widget.comments.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0; // Reset to first comment
      }

      _scrollToIndex(_currentIndex);
    });
  }

  void _scrollToIndex(int index) {
    if (!mounted || !_scrollController.hasClients) return; // Ensure widget is mounted and has scroll clients

    _scrollController.animateTo(
      index * 53.0, // Adjust height as per comment widget
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel timer to prevent calling on disposed widget
    _scrollController.dispose(); // Dispose the controller
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

    return widget.comments.isEmpty
        ? Container()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: AppString().topComments,
                fontSize: 11.dp,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                fontWeight: FontWeight.w400,
                color: AppColors.textHintColor,
              ),
              SizedBox(height: 8.dp),
              SizedBox(
                height: 53, // Single comment height
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: widget.comments.length,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    return _buildCommentItem(widget.comments[index]);
                  },
                ),
              ),
            ],
          );
  }

  Widget _buildCommentItem(PostComment comment) {
    return SizedBox(
      height: 53,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 0, right: 13),
            child: ClipOval(
              child: Image.network(
                comment.profileImage ?? '',
                height: 36,
                width: 36,
                errorBuilder: (context, error, stackTrace) =>
                    IconWidget(image: IconsAsset.photos)
                    // Image.file(
                    //   File(comment.profileImage ?? ''),
                    //   height: 36,
                    //   width: 36,
                    //   fit: BoxFit.cover,
                    // ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: comment.name ?? '',
                    fontWeight: FontWeight.w600,
                    fontSize: 11.dp,
                    color: AppColors.blackTextColor,),
                  Flexible(
                    child: AppText(text: comment.text ?? '',
                      fontWeight: FontWeight.w400,
                      fontSize: 11.dp,
                      // maxLines: 1,
                      // overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      color: AppColors.bottomTextColor,),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class MediaGrid extends StatelessWidget {
  final List<String?> mediaUrls;

  const MediaGrid({super.key, required this.mediaUrls});

  @override
  Widget build(BuildContext context) {
    if (mediaUrls.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        // Large Image (First Image)
        AspectRatio(
          aspectRatio: 16 / 9,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: ImageView(
              play: false,
              // height: 400.dp,
              size: MediaQuery.sizeOf(context),
              image: mediaUrls[0] ?? '',
            ),
          ),
        ),
        const SizedBox(height: 5),
        // Smaller Images (Second & Third)
        if (mediaUrls.length > 1)
          Row(
            children: [
              for (int i = 1; i < mediaUrls.length && i < 3; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: ImageView(
                        play: false,
                        height: 100.dp,
                        size: MediaQuery.sizeOf(context),
                        image: mediaUrls[i] ?? '',
                      ),
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}


class CustomPopupShape extends ShapeBorder {
  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    const double radius = 12.0;
    const double arrowWidth = 24.0;
    const double arrowHeight = 15.0;
    double arrowShift = rect.width / 2 - arrowWidth / 2 - radius;


    Path path = Path()
      ..moveTo(rect.left + radius, rect.top)
      ..lineTo(rect.center.dx - arrowWidth / 2 + arrowShift, rect.top)
      ..lineTo(rect.center.dx + arrowShift, rect.top - arrowHeight)
      ..lineTo(rect.center.dx + arrowWidth / 2 + arrowShift, rect.top)
      ..lineTo(rect.right - radius, rect.top)
      ..arcToPoint(Offset(rect.right, rect.top + radius), radius: const Radius.circular(radius))
      ..lineTo(rect.right, rect.bottom - radius)
      ..arcToPoint(Offset(rect.right - radius, rect.bottom), radius: const Radius.circular(radius))
      ..lineTo(rect.left + radius, rect.bottom)
      ..arcToPoint(Offset(rect.left, rect.bottom - radius), radius: const Radius.circular(radius))
      ..lineTo(rect.left, rect.top + radius)
      ..arcToPoint(Offset(rect.left + radius, rect.top), radius: const Radius.circular(radius))
      ..close();
    return path;
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    // Shadow paint
    final Paint shadowPaint = Paint()
      ..color = Colors.transparent // Adjust shadow opacity
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8); // Blur effect

    // Inflate the rect more at the top to shift the shadow upward
    final Rect inflatedRect = Rect.fromLTRB(
      rect.left - 4, // Inflate left
      rect.top - 15,  // Inflate top more to shift shadow upward
      rect.right + 8, // Inflate right
      rect.bottom + 8, // Inflate bottom
    );

    // Draw the shadow
    final Path shadowPath = getOuterPath(inflatedRect); // Use the inflated rect
    canvas.drawPath(shadowPath, shadowPaint);

    // Main shape paint
    final Paint shapePaint = Paint()
      ..color = Colors.transparent // Background color of the popup
      ..style = PaintingStyle.fill;

    // Draw the main shape
    final Path shapePath = getOuterPath(rect);
    canvas.drawPath(shapePath, shapePaint);
  }

  @override
  ShapeBorder scale(double t) => this;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return getOuterPath(rect, textDirection: textDirection);
  }
}
