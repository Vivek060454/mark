import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/home/widget/menu_option_widget.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import 'package:readmore/readmore.dart';
import '../../helper/check_internet_connection.dart';
import '../../helper/date_formatter.dart';
import '../../helper/number_formatter.dart';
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
            title: Row(
              children: [
                roundNetworkCacheImgWidget(
                  imageUrl: '',
                  height: 29.dp,
                  width: 29.dp,
                  fit: BoxFit.contain,
                  errorWidget: (p0, p1, p2) =>
                      SvgPicture.asset(IconsAsset.profileNew),
                ),
                const SizedBox(width: 8),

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
            leadingWidth: 30.dp,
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
            aspectRatio: 14 / 9,
            items: widget.items,
            itemBuilder: (context, image, index) {
              return MyRippleEffectWidget(
                onTap: (){
                  _showImageDialog(context, widget.items, index);
                },
                child: ImageView(
                  // height: 400.h,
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
                  trimCollapsedText: AppString.showMore,
                  trimExpandedText: AppString.showLess,
                  moreStyle: TextStyle(
                      fontSize: 11.dp,
                      fontWeight: FontWeight.w400,
                      color: Colors.blue),
                  lessStyle: TextStyle(
                      fontSize: 11.dp,
                      fontWeight: FontWeight.w400,
                      color: Colors.blue),
                ),
                SizedBox(
                  height: 8.dp,
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.outlineColor)),
                      child: Row(
                        children: [
                          IconWidget(
                            image: true
                                ? IconsAsset.favorite
                                : IconsAsset.favoriteIcon,
                            height: 16.dp,
                            width: 16.dp,
                          ),
                          SizedBox(
                            width: 6.dp,
                          ),
                          AppText(
                            text: NumberFormatter().formatNumber(8766),
                            fontSize: 14.dp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.bottomTextColor,
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 16.dp,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.outlineColor)),
                      child: Row(
                        children: [
                          IconWidget(
                            image: IconsAsset.share1,
                            height: 14.dp,
                            width: 14.dp,
                            imageColor: AppColors.containerShadesColor,
                          ),
                          SizedBox(
                            width: 6.dp,
                          ),
                          AppText(
                            text: NumberFormatter().formatNumber(8766),
                            fontSize: 14.dp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.bottomTextColor,
                          )
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10.dp,
                ),
                Divider(
                  height: 1.dp,
                )
              ],
            ),
          ),
          Expanded(
            child: CommentWidgetV2(
              postId: widget.postId,
            ),
          ),
        ],
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child:Table(
          columnWidths: const {
            0:FlexColumnWidth(1.5),
            1:FlexColumnWidth(7),
            2:FlexColumnWidth(1.5)
          },
          children: [
            TableRow(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6,right: 6),
                    child: ClipOval(
                      child: roundNetworkCacheImgWidget(
                        imageUrl: AppSharedPreference.getOnlineProfileImage ?? '',
                        height: 36,
                        width: 36,
                        errorWidget: (p0, p1, p2) => Image.file(
                          File(AppSharedPreference.getOfflineProfileImage ?? ''),
                          height: 36,
                          width: 36,
                          fit: BoxFit.cover,),
                      ),
                    ),
                  ),
                ),
                CustomTextField(
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                  hintText: AppString.addComment,
                  controller: homeController.commentText,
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
                      : Container(

                      decoration: const BoxDecoration(
                        color: AppColors.primaryColor1,
                        shape: BoxShape.circle
                      ),
                      child:  const Padding(
                        padding: EdgeInsets.all(6.0),
                        child: IconWidget(image: IconsAsset.share3,),
                      )),
                ),
              ]
            )
          ],
        )
      ),
    );
  }
  void _showImageDialog(BuildContext context, List<String?> images, int initialIndex) {
    showDialog(
      context: context,
      builder: (context) {
        RxInt currentIndex = initialIndex.obs;
        return Dialog(
          backgroundColor: AppColors.white,
          child: Obx(() => Stack(
            alignment: Alignment.center,
            children: [
              AspectRatio(
                aspectRatio: 6/9,
                child: ImageView(
                  size: MediaQuery.of(context).size,
                  image: images[currentIndex.value] ?? '',
                ),
              ),
              Positioned(
                left: 10,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () {
                    if (currentIndex.value > 0) {
                      currentIndex.value -= 1;
                    }
                  },
                ),
              ),
              Positioned(
                right: 10,
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                  onPressed: () {
                    if (currentIndex.value < images.length - 1) {
                      currentIndex.value += 1;
                    }
                  },
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () {
                    Get.back();
                  },
                ),
              ),
            ],
          )),
        );
      },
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
    homeController.getCommentController(page: 1, postId: widget.postId);
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration:  const BoxDecoration(
        color: AppColors.white1Color,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           SizedBox(height: 8.dp),
        Obx(()=>  Row(
          children: [
            AppText(
              text: AppString.comments,
              fontSize: 15.dp,
              color: Colors.black,
              fontWeight: FontWeight.w400,
              fontFamily: AppString.tcccFontFamilyName,
            ),
            SizedBox(width: 6.dp),
            AppText(
              text: '${homeController.commentListModel.value.data?.data?.length ??0}',
              fontSize: 13.dp,
              color: AppColors.red,
              fontWeight: FontWeight.w400,
            ),
          ],
        ),),
           SizedBox(height: 4.dp),
          Obx(
            () => homeController.isCommentLoading.value
                ? const CircularLoader()
                : (homeController.commentListModel.value.data?.data ?? [])
                        .isEmpty
                    ?
                    // const SizedBox()
                    Center(
                        child: AppText(
                          text: AppString.noDataFound,
                          fontWeight: FontWeight.w400,
                          fontSize: 17.dp,
                          textAlign: TextAlign.center,
                          letterSpacing: 0.5,
                        ),
                      )
                    : Expanded(
                        child: SingleChildScrollView(
                          child: CustomListView<CommentListData>(
                            padding: const EdgeInsets.only(top: 4,bottom: 36),
                              fetchMore:
                                  homeController.commentHasMoreData.value,
                              controller: _scrollController,
                              scrollDirection: Axis.vertical,
                              loader: const Center(
                                child: CircularProgressIndicator(),
                              ),
                              listOfData: homeController
                                      .commentListModel.value.data?.data ??
                                  [],
                              itemBuilder: (context, comment, index) {
                                RxBool isLiked =
                                    (comment.isLikesByAuthUser == 1).obs;
                                RxInt likesCount =
                                    (comment.likes ?? 0).obs;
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
                                              imageUrl:
                                                  comment.profileImage ?? '',
                                              height: 29.dp,
                                              width: 29.dp,
                                              fit: BoxFit.contain),
                                          Padding(
                                            padding:
                                                EdgeInsets.only(left: 8.dp),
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
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 12.dp,
                                                      color: AppColors
                                                          .blackTextColor,
                                                    ),
                                                    AppText(
                                                      text: AppDateFormatter()
                                                          .calculateDaysToGoFor(
                                                              comment.createdAt
                                                                  .toString()),
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 13.dp,
                                                      color: Colors.grey,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5.dp,
                                                ),
                                                ReadMoreText(
                                                  comment.isTranslated !=
                                                              null &&
                                                          comment.isTranslated ==
                                                              true &&
                                                          comment.translatedText !=
                                                              null
                                                      ? comment
                                                              .translatedText ??
                                                          ''
                                                      : comment.text ?? '',
                                                  trimMode: TrimMode.Line,
                                                  trimLines: 5,
                                                  preDataTextStyle: TextStyle(
                                                    fontSize: 11.dp,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors
                                                        .bottomTextColor,
                                                  ),
                                                  postDataTextStyle: TextStyle(
                                                    fontSize: 11.dp,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors
                                                        .bottomTextColor,
                                                  ),
                                                  colorClickableText:
                                                      Colors.pink,
                                                  trimCollapsedText:
                                                      ' ${AppString.showMore}',
                                                  trimExpandedText:
                                                      ' ${AppString.showLess}',
                                                  moreStyle: TextStyle(
                                                      fontSize: 11.dp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.grey),
                                                  lessStyle: TextStyle(
                                                      fontSize: 11.dp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.grey),
                                                ),
                                                SizedBox(
                                                  height: 4.dp,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                   Obx(()=>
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
                                                             child: IconWidget(
                                                               image: isLiked.value
                                                                   ? IconsAsset
                                                                   .favoriteIcon
                                                                   : IconsAsset
                                                                   .favorite,
                                                               height: 16.dp,
                                                               width: 16.dp,
                                                             ),
                                                           ),
                                                           SizedBox(width: 4.dp),
                                                           AppText(
                                                             text: isLiked.value?AppString.likedAlready:AppString.like,
                                                             // '${isLiked.value ? ((comment.likes ?? 0) + 1) : (comment.likes ?? 0)}',
                                                             fontWeight:
                                                             FontWeight.w400,
                                                             fontSize: 12.dp,
                                                             color:isLiked.value?AppColors.containerShadesColor: AppColors.primaryColor1,
                                                           ),
                                                           SizedBox(width: 8.dp),
                                                           SizedBox(
                                                             width: 8.dp,
                                                           ),
                                                           comment.isCommentByAuthUser ==
                                                               1
                                                               ? IconButton(
                                                               onPressed: () {
                                                                 homeController
                                                                     .deleteCommentController(
                                                                   commentId:
                                                                   comment.id ??
                                                                       0,
                                                                   postId:
                                                                   comment.postId ??
                                                                       0,
                                                                 );
                                                               },
                                                               icon: Icon(
                                                                 Icons.delete,
                                                                 size: 19,
                                                                 color:
                                                                 AppColors
                                                                     .grey,
                                                               ))
                                                               : Container(),
                                                         ],
                                                       ),),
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
                                                                            ?.data?[index]
                                                                            .isTranslated ??
                                                                        false)
                                                                    ? AppString.showOriginal
                                                                    : AppString.translate,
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
          ),
        ],
      ),
    );
  }
}
