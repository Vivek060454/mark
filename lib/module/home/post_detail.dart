import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/post_list_model.dart';
import 'package:mark_app/module/home/service/home_service.dart';
import 'package:mark_app/module/home/widget/menu_option_widget.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import 'package:readmore/readmore.dart';
import 'package:shimmer/shimmer.dart';
import '../../helper/check_internet_connection.dart';
import '../../helper/date_formatter.dart';
import '../../helper/number_formatter.dart';
import '../../helper/shared_preference.dart';
import '../../helper/snackbar_helper.dart';
import '../../model/comment_list_model.dart';
import '../../model/gallery_model.dart';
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
  final int postId;
  final bool isNavigatedFromExecution;
  final PostListData? post;
  final GalleryList? gallery;
  final int postType;

  const PostDetailScreen({
    super.key,
    required this.postId,
    required this.isNavigatedFromExecution,
    this.post,
    this.gallery,
    required this.postType,
  });

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final HomeController homeController = Get.find();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeController.getPostDetailsController(widget.postId);

      homeController.getCommentController(page: 1, postId: widget.postId);
    });

    super.initState();
  }




  @override
  void dispose() {

    // TODO: implement dispose
    super.dispose();
  }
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
            // centerTitle: true,
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            title: Obx(
              () => Row(
                children: [
                  roundNetworkCacheImgWidget(
                    imageUrl: homeController
                            .postDetailModel.value.data?.postUserProfileImage ??
                        '',
                    height: 29.dp,
                    width: 29.dp,
                    fit: BoxFit.contain,
                    errorWidget: (p0, p1, p2) =>
                        SvgPicture.asset(IconsAsset.profileNew),
                  ),
                   SizedBox(width: MediaQuery.of(context).size.width * 0.02,),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,

                    child: AppText(
                      text: homeController
                              .postDetailModel.value.data?.postUserName ??
                          '',
                      fontWeight: FontWeight.w400,
                      fontSize: 17.dp,
                      // textAlign: TextAlign.center,
                      // letterSpacing: 0.5,
                      fontFamily: AppString.tcccFontFamilyName,
                    ),
                  ),
                ],
              ),
            ),
            leadingWidth:MediaQuery.of(context).size.width * 0.08,
            leading: MyRippleEffectWidget(
              onTap: () => Navigator.pop(context),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.08,
                child: SvgPicture.asset(
                  fit: BoxFit.scaleDown,
                  IconsAsset.back,

                ),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() {
            RxBool isLiked =
                (homeController.postDetailModel.value.data?.isLikesByAuthUser ==
                        1)
                    .obs;
            RxInt likesCount =
                (homeController.postDetailModel.value.data?.likes ?? 0).obs;
            RxInt shareCount =
                (homeController.postDetailModel.value.data?.shares ?? 0).obs;
            return homeController.isLoadingPostDetails.value
                ? Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Column(
                      children: [
                        Shimmer.fromColors(
                          baseColor: AppColors.containerBgColor,
                          highlightColor:
                              AppColors.containerBgColor.withOpacity(0.1),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: MediaQuery.of(context).size.height * 0.3,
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
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                height:MediaQuery.of(context).size.height * 0.02,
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
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                height:MediaQuery.of(context).size.height * 0.015,
                                width: MediaQuery.of(context).size.width * 0.6,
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
                              Row(
                                children: [
                                  Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    height: MediaQuery.of(context).size.height * 0.04,
                                    width:MediaQuery.of(context).size.width * 0.2,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      gradient: const LinearGradient(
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
                                  SizedBox(
                                    width: 15.dp,
                                  ),
                                  Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    height: MediaQuery.of(context).size.height * 0.04,
                                    width:MediaQuery.of(context).size.width * 0.2,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      gradient: const LinearGradient(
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
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        (homeController
                            .postDetailModel.value.data?.media ??
                            []).isEmpty?SizedBox():
                   ProductDetailCoursel<String?>(
                          aspectRatio: 14 / 9,
                          items: homeController
                                  .postDetailModel.value.data?.media ??
                              [],
                          itemBuilder: (context, image, index) {
                            return MyRippleEffectWidget(
                              onTap: () {
                                _showImageDialog(
                                    context,
                                    homeController.postDetailModel.value.data
                                            ?.media ??
                                        [],
                                    index,
                                    widget.isNavigatedFromExecution);
                              },
                              child: ImageView(
                                play: false,
                                height: 400.h,
                                size: size,
                                image: image ?? '',
                              ),
                            );
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Table(
                                columnWidths: const {
                                  0: FlexColumnWidth(7),
                                  1: FlexColumnWidth(3)
                                },
                                children: [
                                  TableRow(children: [
                                    if (homeController.postDetailModel.value
                                            .data?.caption !=
                                        null)
                                      ReadMoreText(
                                        homeController.postDetailModel.value
                                                .data?.caption ??
                                            '',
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
                                        trimCollapsedText: AppString().showMore,
                                        trimExpandedText: AppString().showLess,
                                        moreStyle: TextStyle(
                                            fontSize: 11.dp,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.blue),
                                        lessStyle: TextStyle(
                                            fontSize: 11.dp,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.blue),
                                      ),
                                    Obx(
                                      () => Align(
                                        alignment: Alignment.topRight,
                                        child: AppText(
                                          text: AppDateFormatter()
                                              .calculateDaysToGoFor(
                                                  homeController.postDetailModel
                                                          .value.data?.createdAt
                                                          .toString() ??
                                                      ''),
                                          // .substring(0, 3),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 13.dp,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    )
                                  ])
                                ],
                              ),
                              SizedBox(
                                height: 8.dp,
                              ),
                              Obx(
                                () => Row(
                                  children: [
                                    MyRippleEffectWidget(
                                      onTap: () async {
                                        if (!await CheckInternetConnection()
                                            .internetAvailable()) {
                                          AppSnackBar.noInterNetSnackBar();
                                          return;
                                        }

                                        // final isLiked = homeController.postDetailModel.value.data?.isLikesByAuthUser == 1;

                                        if (isLiked.value) {
                                          homeController.disLikePostController(
                                              postId: homeController
                                                      .postDetailModel
                                                      .value
                                                      .data
                                                      ?.id ??
                                                  0);

                                          homeController.postDetailModel.value
                                              .data?.isLikesByAuthUser = 0;
                                          if (widget.postType == 1) {
                                            widget.post?.likes =
                                                widget.post!.likes! - 1;
                                            widget.post?.isLikesByAuthUser = 0;
                                            isLiked.value = false;
                                            likesCount.value--;
                                          } else {
                                            widget.gallery?.likes =
                                                widget.gallery!.likes! - 1;
                                            widget.gallery?.isLikesByAuthUser =
                                                0;
                                            isLiked.value = false;
                                            likesCount.value--;
                                            log('khjvgv${widget.gallery?.likes}');
                                          }
                                        } else {
                                          homeController.likePostController(
                                              postId: homeController
                                                      .postDetailModel
                                                      .value
                                                      .data
                                                      ?.id ??
                                                  0);

                                          homeController.postDetailModel.value
                                              .data?.isLikesByAuthUser = 1;
                                          if (widget.postType == 1) {
                                            widget.post?.likes =
                                                widget.post!.likes! + 1;
                                            widget.post?.isLikesByAuthUser = 1;
                                            isLiked.value = true;
                                            likesCount.value++;
                                          } else {
                                            widget.gallery?.likes =
                                                widget.gallery!.likes! + 1;
                                            widget.gallery?.isLikesByAuthUser =
                                                1;
                                            isLiked.value = true;
                                            likesCount.value++;
                                          }
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 4),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: AppColors.outlineColor)),
                                        child: Row(
                                          children: [
                                            IconWidget(
                                              image: isLiked.value
                                                  ? IconsAsset.favorite
                                                  : IconsAsset.favoriteIcon,
                                              height: 16.dp,
                                              width: 16.dp,
                                            ),
                                            SizedBox(
                                              width: 6.dp,
                                            ),
                                            AppText(
                                              text: NumberFormatter()
                                                  .formatNumber(
                                                      likesCount.value),
                                              fontSize: 14.dp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.bottomTextColor,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width * 0.03,
                                    ),
                                    MyRippleEffectWidget(
                                      onTap: () async {
                                        if (!await CheckInternetConnection()
                                            .internetAvailable()) {
                                          AppSnackBar.noInterNetSnackBar();
                                          return;
                                        }
                                        homeController.sharePostController(
                                            postId: homeController
                                                    .postDetailModel
                                                    .value
                                                    .data
                                                    ?.id ??
                                                0);
                                        downloadAndShareImage(
                                            homeController.postDetailModel.value
                                                    .data?.media?[0] ??
                                                '',
                                            homeController.postDetailModel.value
                                                    .data?.caption ??
                                                '',
                                            homeController.postDetailModel.value
                                                    .data?.postUrl ??
                                                '',
                                            homeController.postDetailModel.value
                                            .data?.id ??
                                        0,widget.postType==1?true:false,"post"
                                        );
                                        if (widget.postType == 1) {
                                          widget.post?.shares =
                                              widget.post!.shares! + 1;
                                          shareCount.value++;

                                        } else {
                                          widget.gallery?.shares =
                                              widget.gallery!.shares! + 1;
                                          shareCount.value++;

                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 4),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: AppColors.outlineColor)),
                                        child: Row(
                                          children: [
                                            IconWidget(
                                              image: IconsAsset.share1,
                                              height: 14.dp,
                                              width: 14.dp,
                                              imageColor: AppColors
                                                  .containerShadesColor,
                                            ),
                                            SizedBox(
                                              width: 6.dp,
                                            ),
                                            AppText(
                                              text: NumberFormatter()
                                                  .formatNumber(
                                                      shareCount.value),
                                              fontSize: 14.dp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.bottomTextColor,
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10.dp,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 8.dp,
                        )
                      ],
                    ),
                  );
          }),
          Expanded(
            child: CommentWidgetV2(
              postType: widget.postType,
              post: widget.post,
              gallery: widget.gallery,
              postId: widget.postId,
            ),
          ),
        ],
      ),
      bottomSheet: Padding(
          padding:
              const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 15),
          child: Table(
            columnWidths: const {
              0: FlexColumnWidth(1.5),
              1: FlexColumnWidth(7),
              2: FlexColumnWidth(1.5)
            },
            children: [
              TableRow(children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6, right: 6),
                    child: ClipOval(
                      child: roundNetworkCacheImgWidget(
                        imageUrl:
                            AppSharedPreference.getOnlineProfileImage ?? '',
                        height: 36,
                        width: 36,
                        errorWidget: (p0, p1, p2) => Image.file(
                          File(
                              AppSharedPreference.getOfflineProfileImage ?? ''),
                          height: 36,
                          width: 36,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                CustomTextField(
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                  hintText: AppString().addComment,
                  controller: homeController.commentText,
                ),
                IconButton(
                  onPressed: homeController.isWriteCommentLoading.value
                      ? null
                      : () {
                          if (homeController.commentText.text.isNotEmpty) {
                            homeController.writeCommentController(
                                postId: widget.postId);

                            if (widget.postType == 1) {
                              widget.post?.comments =
                                  widget.post!.comments! + 1;
                            } else {
                              widget.gallery?.comments =
                                  widget.gallery!.comments! + 1;
                            }
                          }
                       Future.delayed(Duration(milliseconds: 300),((){
                         FocusScope.of(context).unfocus();
                       }));
                        },
                  icon: homeController.isWriteCommentLoading.value
                      ? const CircularProgressIndicator()
                      : Container(
                          decoration: const BoxDecoration(
                              color: AppColors.primaryColor1,
                              shape: BoxShape.circle),
                          child: const Padding(
                            padding: EdgeInsets.all(6.0),
                            child: IconWidget(
                              image: IconsAsset.share3,
                            ),
                          )),
                ),
              ])
            ],
          )),
    );
  }

  void _showImageDialog(BuildContext context, List<String?> images,
      int initialIndex, bool isNavigatedFromExecution) {
    showDialog(

      context: context,
      builder: (context) {
        RxInt currentIndex = initialIndex.obs;

        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: Obx(() {
            final imageUrl = images[currentIndex.value]?.trim() ?? '';
            final isVideo = imageUrl.toLowerCase().endsWith('.mp4') ||
                imageUrl.toLowerCase().endsWith('.mkv') ||
                imageUrl.toLowerCase().endsWith('.mov') ||
                imageUrl.toLowerCase().endsWith('.webm');

            return Stack(
              alignment: Alignment.center,
              children: [
                FittedBox(
                  fit: BoxFit.contain,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width,
                      maxHeight: MediaQuery.of(context).size.height,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: isVideo
                          ? Center(
                            child: FittedBox(
                              child: ImageView(
                                key: ValueKey(imageUrl), // Forces widget rebuild
                                play: true,
                                size: MediaQuery.of(context).size,
                                image: imageUrl,
                              ),
                                                    fit: BoxFit.none,
                            ),
                          )
                          : InteractiveViewer(
                        minScale: 1,
                        maxScale: 4,
                        child: Image.network(imageUrl),
                      ),
                    ),
                  ),
                ),
                if (!isNavigatedFromExecution)
                  Positioned(
                    left: 10,
                    child: MyRippleEffectWidget(
                      onTap: (){
                        if (currentIndex.value > 0) {
                          currentIndex.value -= 1;
                        }
                      },
                      child: SizedBox(
                        height: 65,
                        child: const Icon(Icons.arrow_back_ios,
                          color: AppColors.redColor,),
                      ),
                    ),
                  ),
                if (!isNavigatedFromExecution)
                  Positioned(
                    right: 10,
                    child: MyRippleEffectWidget(
                      onTap: (){
                        if (currentIndex.value < images.length - 1) {
                          currentIndex.value += 1;
                        }
                      },
                      child: const SizedBox(
                        height: 65,
                        child: Icon(Icons.arrow_forward_ios,
                            color: AppColors.redColor),
                      ),
                    ),
                  ),
                if (!isNavigatedFromExecution)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: MyRippleEffectWidget(
                      onTap: (){
                        Get.back();
                      },
                      child:  MyRippleEffectWidget(
                        onTap: () {
                          Get.back();
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                            decoration: BoxDecoration(
                                color: AppColors.primaryColor1,
                              borderRadius: BorderRadius.circular(8)
                            ),
                            child: Row(
                              children: [
                                AppText(text: 'Close',fontSize: 16.dp,color: AppColors.white,fontWeight: FontWeight.w600,),
                                SizedBox(width: 5.dp,),
                                 IconWidget(image: IconsAsset.cancel,imageColor: AppColors.white1Color,height: 13.dp,width: 13.dp,),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }),
        );
      },
    );
  }

}

class CommentWidgetV2 extends StatefulWidget {
  final int postId;
  final PostListData? post;
  final GalleryList? gallery;
  final int postType;

  const CommentWidgetV2({
    super.key,
    required this.postId,
    this.post,
    this.gallery,
    required this.postType,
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
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: AppColors.white1Color,
        // borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8.dp),
            Obx(
              () => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(  // Ensures text does not exceed available space
                    child: AppText(
                      text: AppString().comments,
                      fontSize: 15.dp,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                      fontFamily: AppString.tcccFontFamilyName,
                      overflow: TextOverflow.ellipsis, // Truncate if too long
                      maxLines: 1, // Ensures it stays on a single line
                    ),
                  ),
                  SizedBox(width: 6.dp),
                  AppText(
                    text: '${homeController.totalCommentPostDetail.value}',
                    fontSize: 13.dp,
                    color: AppColors.red,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
            SizedBox(height: 4.dp),
            Obx(
              () =>
                  homeController.isCommentOnceLoading.value
                      ? const CircularLoader()
                      :
                  (homeController.commentListModel.value.data?.data ?? []).isEmpty
                      ?
                      // const SizedBox()
                  Padding(
                    padding: const EdgeInsets.only(top: 64),
                    child: Center(
                      child: Column(
                        children: [
                          AppText(
                            text: AppString().noCommentFound,
                            fontWeight: FontWeight.w600,
                            fontSize: 16.dp,
                            textAlign: TextAlign.center,
                          ),
                          AppText(
                            text: 'Start the conversation',
                            fontWeight: FontWeight.w400,
                            fontSize: 11.dp,
                            textAlign: TextAlign.center,
                            color: AppColors.lightGreyText,
                          ),
                        ],
                      ),
                    ),
                  )
                      : Expanded(
                          child: CustomListView<CommentListData>(
                              padding: const EdgeInsets.only(top: 4, bottom: 64),
                              fetchMore: homeController.commentHasMoreData.value,
                              controller: _scrollController,
                              loader: const Center(
                                child: CircularLoader(),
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
                                      },
                                      children: [
                                        TableRow(children: [
                                          roundNetworkCacheImgWidget(
                                              errorWidget: (p0, p1, p2) =>
                                                  Image.file(
                                                    File(AppSharedPreference
                                                            .getOfflineProfileImage ??
                                                        ''),
                                                    width: MediaQuery.of(context).size.height*0.045,
                                                    height:MediaQuery.of(context).size.height*0.045,
                                                    fit: BoxFit.cover,
                                                  ),
                                              imageUrl:
                                                  comment.profileImage ?? '',
                                              width: MediaQuery.of(context).size.height*0.045,
                                              height:MediaQuery.of(context).size.height*0.045,
                                              fit: BoxFit.cover),
                                          Padding(
                                            padding: EdgeInsets.only(left: 8.dp),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    AppText(
                                                      text: comment.name ?? '',
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 12.dp,
                                                      color: AppColors
                                                          .blackTextColor,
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
                                                  preDataTextStyle: TextStyle(
                                                    fontSize: 11.dp,
                                                    fontWeight: FontWeight.w400,
                                                    color:
                                                        AppColors.bottomTextColor,
                                                  ),
                                                  postDataTextStyle: TextStyle(
                                                    fontSize: 11.dp,
                                                    fontWeight: FontWeight.w400,
                                                    color:
                                                        AppColors.bottomTextColor,
                                                  ),
                                                  colorClickableText: Colors.pink,
                                                  trimCollapsedText:
                                                      ' ${AppString().showMore}',
                                                  trimExpandedText:
                                                      ' ${AppString().showLess}',
                                                  moreStyle: TextStyle(
                                                      fontSize: 11.dp,
                                                      fontWeight: FontWeight.w400,
                                                      color: Colors.grey),
                                                  lessStyle: TextStyle(
                                                      fontSize: 11.dp,
                                                      fontWeight: FontWeight.w400,
                                                      color: Colors.grey),
                                                ),
                                                SizedBox(
                                                  height: 11.dp,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Obx(
                                                      () => Row(
                                                        children: [
                                                          comment.isCommentByAuthUser ==
                                                                  1
                                                              ? MyRippleEffectWidget(
                                                                  onTap: () {
                                                                    homeController
                                                                        .deleteCommentController(
                                                                      commentId:
                                                                          comment.id ??
                                                                              0,
                                                                      postId:
                                                                          comment.postId ??
                                                                              0,
                                                                    );


                                                                    if (widget
                                                                            .postType ==
                                                                        1) {
                                                                      widget.post
                                                                          ?.comments = widget
                                                                              .post!
                                                                              .comments! -
                                                                          1;
                                                                    } else {
                                                                      widget
                                                                          .gallery
                                                                          ?.comments = widget
                                                                              .gallery!
                                                                              .comments! -
                                                                          1;
                                                                    }

                                                                  },
                                                                  child:
                                                                      IconWidget(
                                                                    image:
                                                                        IconsAsset
                                                                            .delete,
                                                                    imageColor:
                                                                        AppColors
                                                                            .grey,
                                                                  ))
                                                              : MyRippleEffectWidget(
                                                                  onTap: () {
                                                                    homeController
                                                                        .reportCommentController(
                                                                      commentId:
                                                                          comment.id ??
                                                                              0,
                                                                    );
                                                                  },
                                                                  child:
                                                                      IconWidget(
                                                                    image:
                                                                        IconsAsset
                                                                            .report,
                                                                    imageColor:
                                                                        AppColors
                                                                            .grey,
                                                                  )),
                                                          SizedBox(width: 16.dp),
                                                          MyRippleEffectWidget(
                                                            onTap: () async {
                                                              if (!await CheckInternetConnection()
                                                                  .internetAvailable()) {
                                                                AppSnackBar
                                                                    .noInterNetSnackBar();
                                                                return;
                                                              }
                                                              if (isLiked.value) {
                                                                isLiked.value =
                                                                    false;
                                                                likesCount
                                                                    .value--;
                                                                comment.isLikesByAuthUser =
                                                                    0;
                                                                homeController
                                                                    .disLikeCommentController(
                                                                        commentId:
                                                                            comment.id ??
                                                                                0);
                                                              } else {
                                                                isLiked.value =
                                                                    true;
                                                                likesCount
                                                                    .value++;
                                                                comment.isLikesByAuthUser =
                                                                    1;
                                                                homeController
                                                                    .likeCommentController(
                                                                        commentId:
                                                                            comment.id ??
                                                                                0);
                                                              }
                                                            },
                                                            child: Row(
                                                              children: [
                                                                IconWidget(
                                                                  image: isLiked
                                                                          .value
                                                                      ? IconsAsset
                                                                          .favoriteIcon
                                                                      : IconsAsset
                                                                          .favorite,
                                                                  height: 16.dp,
                                                                  width: 16.dp,
                                                                ),
                                                                SizedBox(
                                                                    width: 4.dp),
                                                                SizedBox(
                                                                  width:MediaQuery.of(context).size.width * 0.3,
                                                                  child: AppText(
                                                                    text: isLiked
                                                                            .value
                                                                        ? AppString()
                                                                            .likedAlready
                                                                        : AppString()
                                                                            .like,
                                                                    // '${isLiked.value ? ((comment.likes ?? 0) + 1) : (comment.likes ?? 0)}',
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize: 12.dp,
                                                                    maxLines: 1,
                                                                    overflow: TextOverflow.ellipsis,
                                                                    color: isLiked
                                                                            .value
                                                                        ? AppColors
                                                                            .containerShadesColor
                                                                        : AppColors
                                                                            .primaryColor1,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    comment.isTccc == 0
                                                        ? MyRippleEffectWidget(
                                                            onTap: () async {
                                                              await homeController
                                                                  .translateComment(
                                                                      index);
                                                            },
                                                            child: Align(
                                                              alignment:Alignment.topRight,
                                                              child: SizedBox(
                                                                width:MediaQuery.of(context).size.width * 0.2,
                                                                child: AppText(
                                                                  text: (homeController
                                                                              .commentListModel
                                                                              .value
                                                                              .data
                                                                              ?.data?[
                                                                                  index]
                                                                              .isTranslated ??
                                                                          false)
                                                                      ? AppString()
                                                                          .showOriginal
                                                                      : AppString()
                                                                          .translate,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  fontSize: 11.dp,
                                                                  color:
                                                                      Colors.blue,
                                                                  maxLines: 1,
                                                                  overflow: TextOverflow.ellipsis,
                                                                  textAlign: TextAlign.right,
                                                                ),
                                                              ),
                                                            ),
                                                          )
                                                        : Container(),
                                                  ],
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
            ),
          ],
        ),
      ),
    );
  }
}
