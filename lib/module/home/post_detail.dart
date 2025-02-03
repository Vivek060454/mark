import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/home/widget/comment_widget.dart';
import 'package:mark_app/module/home/widget/menu_option_widget.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:readmore/readmore.dart';

import '../../helper/check_internet_connection.dart';
import '../../helper/date_formatter.dart';
import '../../helper/shared_preference.dart';
import '../../helper/snackbar_helper.dart';
import '../../model/comment_list_model.dart';
import '../../utils/app_colors.dart';
import '../../widgets/app_text.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/image _view_widget.dart';
import '../../widgets/list_view.dart';
import '../../widgets/network_cache_image_widget.dart';
import '../../widgets/post_coursel.dart';
import '../../widgets/ripple_effect_widget.dart';
import 'controller/home_controller.dart';

class PostDetailScreen extends StatefulWidget {
  final List<String?> items;
  final int postId;

  const PostDetailScreen(
      {super.key, required this.items, required this.postId});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final HomeController homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            centerTitle: true,
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            title:    Row(
              children: [
                roundNetworkCacheImgWidget(
                  imageUrl: '',
                  height: 29.dp,
                  width: 29.dp,
                  fit: BoxFit.contain,
                  errorWidget: (p0, p1, p2) =>
                      SvgPicture.asset(IconsAsset.profileNew),
                ),
                SizedBox(width: 8),
                AppText(
                  text: 'Jitesh Jain',
                  fontWeight: FontWeight.w400,
                  fontSize: 17.dp,
                  // textAlign: TextAlign.center,
                  // letterSpacing: 0.5,
                  fontFamily: AppString.tcccFontFamilyName,
                ),
              ],
            ),
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(
                fit: BoxFit.scaleDown,
                IconsAsset.back,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          ProductDetailCoursel<String?>(
             aspectRatio: 9/9,
            items: widget.items,
            itemBuilder: (context, image, index) {
              return ImageView(
                // height: 400.h,
                size: size,
                image: image ?? '',
              );
            },
          ),
          Expanded(
            child: CommentWidgetV2(
              postId: widget.postId,
            ),
          ),
        ],
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: CustomTextField(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                hintText: "Comment",
                controller: homeController.commentText,
              ),
            ),
            IconButton(
              onPressed: homeController.isWriteCommentLoading.value
                  ? null
                  : () {
                      if (homeController.commentText.text.isNotEmpty) {
                        homeController.writeCommentController(
                            postId: widget.postId);
                      }
                    },
              icon: homeController.isWriteCommentLoading.value
                  ? const CircularProgressIndicator()
                  : const IconWidget(image: IconsAsset.share),
            ),
          ],
        ),
      ),
    );
  }
}

class CommentWidgetV2 extends StatefulWidget {
  final int postId;

  const CommentWidgetV2({
    super.key,
    required this.postId,
  });

  @override
  State<CommentWidgetV2> createState() => _CommentWidgetV2State();
}

class _CommentWidgetV2State extends State<CommentWidgetV2> {
  final HomeController homeController = Get.find();

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (homeController.commentHasMoreData.value &&
            !homeController.isCommentLoading.value) {
          homeController.getCommentController(
              page: homeController.commentCurrentPage.value,
              postId: widget.postId);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Center(
          //   child: Icon(
          //     Icons.more_horiz_sharp,
          //     color: Colors.grey,
          //     size: 46.dp,
          //   ),
          // ),

          SizedBox(height: 8),

          Wrap(
            children: [

                ReadMoreText(
                  'Happiness Bottled for You! Open the Adventures of Coca-Cola ❤️ #TasteTheFeeling',
                  trimMode: TrimMode.Line,
                  trimLines: 2,
                  postDataTextStyle: TextStyle(
                      fontSize: 14.dp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.blackTextColor),
                  preDataTextStyle: TextStyle(
                      fontSize: 14.dp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.blackTextColor),
                  colorClickableText: Colors.pink,
                  trimCollapsedText: 'Show more',
                  trimExpandedText: 'Show less',
                  moreStyle: TextStyle(
                      fontSize: 11.dp,
                      fontWeight: FontWeight.w400,
                      color: Colors.blue),
                  lessStyle: TextStyle(
                      fontSize: 11.dp,
                      fontWeight: FontWeight.w400,
                      color: Colors.blue),
                ),


            ],
          ),
          SizedBox(height: 8),

          Row(
            children: [
              AppText(
                text: 'Comments',
                fontSize: 16.dp,
                color: Colors.black,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(width: 6),
              AppText(
                text: '546',
                fontSize: 14.dp,
                color: AppColors.red,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
          Obx(
            () =>
                // homeController.isCommentLoading.value
                //     ? loadingWidget()
                //     :
                (homeController.commentListModel.value.data?.data ?? []).isEmpty
                    ? const SizedBox()
                    // Center(
                    //         child: AppText(
                    //           text: 'No Data Found...',
                    //           fontWeight: FontWeight.w400,
                    //           fontSize: 17.dp,
                    //           textAlign: TextAlign.center,
                    //           letterSpacing: 0.5,
                    //         ),
                    //       )
                    : Expanded(
                        child: CustomListView<CommentListData>(
                            fetchMore: homeController.commentHasMoreData.value,
                            controller: _scrollController,
                            loader: const Center(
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
                                    columnWidths: const {
                                      0: FlexColumnWidth(1),
                                      1: FlexColumnWidth(8),
                                      2: FlexColumnWidth(1)
                                    },
                                    children: [
                                      TableRow(children: [
                                        roundNetworkCacheImgWidget(
                                            imageUrl:
                                                comment.profileImage ?? '',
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
                                                    fontSize: 14.dp,
                                                  ),
                                                  SizedBox(
                                                    width: 5.dp,
                                                  ),
                                                  AppText(
                                                    text: AppDateFormatter()
                                                        .calculateDaysToGoFor(
                                                            comment.createdAt
                                                                .toString()),
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 13.dp,
                                                    color: Colors.grey,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 5.dp,
                                              ),

                                              ReadMoreText(
                                                comment.isTranslated != null &&
                                                        comment.isTranslated ==
                                                            true &&
                                                        comment.translatedText !=
                                                            null
                                                    ? comment.translatedText ??
                                                        ''
                                                    : comment.text ?? '',
                                                trimMode: TrimMode.Line,
                                                trimLines: 5,
                                                colorClickableText: Colors.pink,
                                                trimCollapsedText: ' Show more',
                                                trimExpandedText: ' Show less',
                                                moreStyle: TextStyle(
                                                    fontSize: 11.dp,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.grey),
                                                lessStyle: TextStyle(
                                                    fontSize: 11.dp,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.grey),
                                              ),

                                              // AppText(
                                              //   text: homeController
                                              //       .isTranslated.value
                                              //       ? homeController
                                              //       .translatedText
                                              //       .value
                                              //       : (comment.text ?? ''),
                                              //   fontWeight: FontWeight.w400,
                                              //   fontSize: 14.dp,
                                              //   color: Colors.grey,
                                              // ),
                                              SizedBox(
                                                height: 5.dp,
                                              ),
                                              Row(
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
                                                        comment.isLikesByAuthUser =
                                                            0;
                                                        homeController
                                                            .disLikeCommentController(
                                                                commentId:
                                                                    comment.id ??
                                                                        0);
                                                      } else {
                                                        isLiked.value = true;
                                                        likesCount.value++;
                                                        comment.isLikesByAuthUser =
                                                            1;
                                                        homeController
                                                            .likeCommentController(
                                                                commentId:
                                                                    comment.id ??
                                                                        0);
                                                      }
                                                    },
                                                    child: IconWidget(
                                                      image: isLiked.value
                                                          ? IconsAsset.favorite
                                                          : IconsAsset
                                                              .favoriteIcon,
                                                      height: 16.dp,
                                                      width: 16.dp,
                                                    ),
                                                  ),
                                                  SizedBox(width: 4.dp),
                                                  AppText(
                                                    text: 'Like',
                                                    // '${isLiked.value ? ((comment.likes ?? 0) + 1) : (comment.likes ?? 0)}',
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12.dp,
                                                    color: AppColors.red,
                                                  ),
                                                  SizedBox(width: 70.dp),
                                                  comment.isTccc == 0
                                                      ? MyRippleEffectWidget(
                                                          onTap: () async {
                                                            await homeController
                                                                .translateComment(
                                                                    index);
                                                          },
                                                          child: Center(
                                                            child: AppText(
                                                              text: (homeController
                                                                          .commentListModel
                                                                          .value
                                                                          .data
                                                                          ?.data?[
                                                                              index]
                                                                          .isTranslated ??
                                                                      false)
                                                                  ? 'Show Original'
                                                                  : 'Translate',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              fontSize: 11.dp,
                                                              color:
                                                                  Colors.blue,
                                                            ),
                                                          ),
                                                        )
                                                      : Container(),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          children: [
                                            comment.isCommentByAuthUser == 1
                                                ? IconButton(
                                                    onPressed: () {
                                                      homeController
                                                          .deleteCommentController(
                                                        commentId:
                                                            comment.id ?? 0,
                                                        postId:
                                                            comment.postId ?? 0,
                                                      );
                                                    },
                                                    icon: const Icon(
                                                        Icons.delete))
                                                : Container(),
                                          ],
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
          ),
        ],
      ),
    );
  }
}
