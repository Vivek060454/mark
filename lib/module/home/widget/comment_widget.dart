import 'dart:io';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/post_list_model.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:readmore/readmore.dart';

import '../../../helper/check_internet_connection.dart';
import '../../../helper/date_formatter.dart';
import '../../../helper/shared_preference.dart';
import '../../../helper/snackbar_helper.dart';
import '../../../model/comment_list_model.dart';
import '../../../model/gallery_model.dart';
import '../../../utils/assets.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/custom_textfield.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/list_view.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';
import '../../../widgets/tag_line_loader.dart';
import '../controller/home_controller.dart';

class CommentWidget extends StatefulWidget {
  final int postId;
final PostListData? post;
final GalleryList? gallery;
final int postType;
  const CommentWidget({
    super.key,
    required this.postId,  this.post, required this.postType, this.gallery,
  });

  @override
  State<CommentWidget> createState() => _CommentWidgetState();
}

class _CommentWidgetState extends State<CommentWidget> {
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
    return Stack(
      children: [
        SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16.0),
            height: MediaQuery.of(context).size.height * 0.95,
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
                    size: 46.dp
                  ),
                ),
                Center(
                    child: AppText(
                  text: AppString().comments,
                  fontSize: 16.dp,
                  color: Colors.black,
                  fontWeight: FontWeight.w700,
                )),
                Obx(
                  () =>
                      homeController.isCommentOnceLoading.value
                          ? const CircularLoader()
                          :
                      (homeController.commentListModel.value.data?.data ?? [])
                              .isEmpty
                          ? Center(
                              child: Column(
                                children: [
                                  AppText(
                                    text: AppString().noCommentFound,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 17.dp,
                                    textAlign: TextAlign.center,
                                    letterSpacing: 0.5,
                                  ),
                                  AppText(
                                    text: 'Start the conversation',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 17.dp,
                                    textAlign: TextAlign.center,
                                    color: AppColors.lightGreyText,
                                  ),
                                ],
                              ),
                            )
                          : SingleChildScrollView(
                              child: SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.75,
                                child: CustomListView<CommentListData>(
                                    fetchMore:
                                        homeController.commentHasMoreData.value,
                                    controller: _scrollController,
                                    loader: const Center(
                                      child: CircularLoader(),
                                    ),
                                    listOfData: homeController.commentListModel
                                            .value.data?.data ??
                                        [],
                                    itemBuilder: (context, comment, index) {
                                      RxBool isLiked =
                                          (comment.isLikesByAuthUser == 1).obs;
                                      RxInt likesCount =
                                          (comment.likes ?? 0).obs;
                                      return

                                        Column(
                                          children: [
                                            Table(
                                              columnWidths: const {
                                                0: FlexColumnWidth(1),
                                                1: FlexColumnWidth(8),
                                              },
                                              children: [
                                                TableRow(children: [
                                                  roundNetworkCacheImgWidget(
                                                    errorWidget: (p,p1,p2){
                                                      return Container(
                                                        decoration: const BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: AppColors.primaryColor1
                                                        ),
                                                        child:const IconWidget(image: IconsAsset.profile) ,
                                                      );
                                                    },
                                                      imageUrl:
                                                      comment.profileImage ?? '',
                                                      height: 32.dp,
                                                      width: 32.dp,
                                                      fit: BoxFit.contain),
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
                                                                      ?
                                                                  MyRippleEffectWidget(
                                                                    onTap: () {
                                                                      homeController
                                                                          .deleteCommentController(
                                                                        commentId:
                                                                        comment.id ??
                                                                            0,
                                                                        postId:
                                                                        widget.postId ??
                                                                            0,
                                                                      );
                                                                      if(widget.postType==1){
                                                                        widget.post?.comments = widget.post!.comments!-1;

                                                                      }
                                                                      else{
                                                                        widget.gallery?.comments = widget.gallery!.comments!-1;
                                                                      }

                                                                    },
                                                                    child: IconWidget(image: IconsAsset.delete,imageColor: AppColors.grey,)
                                                                  )
                                                                      :  MyRippleEffectWidget(
                                                                    onTap: () {
                                                                      homeController
                                                                          .reportCommentController(
                                                                        commentId:
                                                                        comment.id ??
                                                                            0,
                                                                        
                                                                      );
                                                                    },
                                                                    child: IconWidget(image: IconsAsset.report,imageColor: AppColors.grey,)
                                                                  ),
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
                                                                        AppText(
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
                                                                          color: isLiked
                                                                              .value
                                                                              ? AppColors
                                                                              .containerShadesColor
                                                                              : AppColors
                                                                              .primaryColor1,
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
                                      //   Column(
                                      //
                                      //
                                      //
                                      //   children: [
                                      //     Table(
                                      //       columnWidths: const {
                                      //         0: FlexColumnWidth(1),
                                      //         1: FlexColumnWidth(8),
                                      //         // 2: FlexColumnWidth(1)
                                      //       },
                                      //       children: [
                                      //         TableRow(children: [
                                      //           roundNetworkCacheImgWidget(
                                      //               imageUrl:
                                      //                   comment.profileImage ??
                                      //                       '',
                                      //               height: 29.dp,
                                      //               width: 29.dp,
                                      //               fit: BoxFit.contain),
                                      //           Padding(
                                      //             padding: EdgeInsets.only(
                                      //                 left: 8.dp),
                                      //             child: Column(
                                      //               crossAxisAlignment:
                                      //                   CrossAxisAlignment
                                      //                       .start,
                                      //               children: [
                                      //                 Row(
                                      //                   mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                      //                   children: [
                                      //                     AppText(
                                      //                       text:
                                      //                           comment.name ??
                                      //                               '',
                                      //                       fontWeight:
                                      //                           FontWeight.w400,
                                      //                       fontSize: 13.dp,
                                      //                       color: AppColors
                                      //                           .blackTextColor,
                                      //                     ),
                                      //                     SizedBox(
                                      //                       width: 5.dp,
                                      //                     ),
                                      //                     AppText(
                                      //                       text: AppDateFormatter()
                                      //                           .calculateDaysToGoFor(
                                      //                               comment
                                      //                                   .createdAt
                                      //                                   .toString()),
                                      //                       fontWeight:
                                      //                           FontWeight.w400,
                                      //                       fontSize: 11.dp,
                                      //                       color: Colors.grey,
                                      //                     ),
                                      //                   ],
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 5.dp,
                                      //                 ),
                                      //
                                      //                 ReadMoreText(
                                      //                   comment.isTranslated !=
                                      //                               null &&
                                      //                           comment.isTranslated ==
                                      //                               true &&
                                      //                           comment.translatedText !=
                                      //                               null
                                      //                       ? comment
                                      //                               .translatedText ??
                                      //                           ''
                                      //                       : comment.text ??
                                      //                           '',
                                      //                   preDataTextStyle:
                                      //                       TextStyle(
                                      //                     fontSize: 11.dp,
                                      //                     fontWeight:
                                      //                         FontWeight.w400,
                                      //                     color: AppColors
                                      //                         .bottomTextColor,
                                      //                   ),
                                      //                   postDataTextStyle:
                                      //                       TextStyle(
                                      //                     fontSize: 11.dp,
                                      //                     fontWeight:
                                      //                         FontWeight.w400,
                                      //                     color: AppColors
                                      //                         .bottomTextColor,
                                      //                   ),
                                      //                   trimMode: TrimMode.Line,
                                      //                   trimLines: 5,
                                      //                   colorClickableText:
                                      //                       Colors.pink,
                                      //                   trimCollapsedText:
                                      //                       ' ${AppString().showMore}',
                                      //                   trimExpandedText:
                                      //                       ' ${AppString().showLess}',
                                      //                   moreStyle: TextStyle(
                                      //                     fontSize: 11.dp,
                                      //                     fontWeight:
                                      //                         FontWeight.w400,
                                      //                     color: AppColors.grey,
                                      //                   ),
                                      //                   lessStyle: TextStyle(
                                      //                     fontSize: 11.dp,
                                      //                     fontWeight:
                                      //                         FontWeight.w400,
                                      //                     color: AppColors.grey,
                                      //                   ),
                                      //                 ),
                                      //
                                      //                 // AppText(
                                      //                 //   text: homeController
                                      //                 //       .isTranslated.value
                                      //                 //       ? homeController
                                      //                 //       .translatedText
                                      //                 //       .value
                                      //                 //       : (comment.text ?? ''),
                                      //                 //   fontWeight: FontWeight.w400,
                                      //                 //   fontSize: 14.dp,
                                      //                 //   color: Colors.grey,
                                      //                 // ),
                                      //                 SizedBox(
                                      //                   height: 5.dp,
                                      //                 ),
                                      //                 comment.isTccc == 0
                                      //                     ? MyRippleEffectWidget(
                                      //                         onTap: () async {
                                      //                           await homeController
                                      //                               .translateComment(
                                      //                                   index);
                                      //                         },
                                      //                         child: Center(
                                      //                           child: AppText(
                                      //                             text: (homeController
                                      //                                         .commentListModel
                                      //                                         .value
                                      //                                         .data
                                      //                                         ?.data?[index]
                                      //                                         .isTranslated ??
                                      //                                     false)
                                      //                                 ? AppString().showOriginal
                                      //                                 : AppString().translate,
                                      //                             fontWeight:
                                      //                                 FontWeight
                                      //                                     .w400,
                                      //                             fontSize:
                                      //                                 11.dp,
                                      //                             color: Colors
                                      //                                 .blue,
                                      //                           ),
                                      //                         ),
                                      //                       )
                                      //                     : Container(),
                                      //               ],
                                      //             ),
                                      //           ),
                                      //           Obx(
                                      //             () => Column(
                                      //               children: [
                                      //                 comment.isCommentByAuthUser ==
                                      //                         1
                                      //                     ? IconButton(
                                      //                         onPressed: () {
                                      //                           homeController
                                      //                               .deleteCommentController(
                                      //                             commentId:
                                      //                                 comment.id ??
                                      //                                     0,
                                      //                             postId: comment
                                      //                                     .postId ??
                                      //                                 0,
                                      //                           );
                                      //                         },
                                      //                         icon: const Icon(
                                      //                             Icons.delete))
                                      //                     : Container(),
                                      //                 MyRippleEffectWidget(
                                      //                   onTap: () async {
                                      //                     if (!await CheckInternetConnection()
                                      //                         .internetAvailable()) {
                                      //                       AppSnackBar
                                      //                           .noInterNetSnackBar();
                                      //                       return;
                                      //                     }
                                      //                     if (isLiked.value) {
                                      //                       isLiked.value =
                                      //                           false;
                                      //                       likesCount.value--;
                                      //                       comment.isLikesByAuthUser =
                                      //                           0;
                                      //                       homeController
                                      //                           .disLikeCommentController(
                                      //                               commentId:
                                      //                                   comment.id ??
                                      //                                       0);
                                      //                     } else {
                                      //                       isLiked.value =
                                      //                           true;
                                      //                       likesCount.value++;
                                      //                       comment.isLikesByAuthUser =
                                      //                           1;
                                      //                       homeController
                                      //                           .likeCommentController(
                                      //                               commentId:
                                      //                                   comment.id ??
                                      //                                       0);
                                      //                     }
                                      //                   },
                                      //                   child: IconWidget(
                                      //                     image: isLiked.value
                                      //                         ? IconsAsset
                                      //                             .favorite
                                      //                         : IconsAsset
                                      //                             .favoriteIcon,
                                      //                     height: 16.dp,
                                      //                     width: 16.dp,
                                      //                   ),
                                      //                 ),
                                      //                 AppText(
                                      //                   text:
                                      //                       '${isLiked.value ? ((comment.likes ?? 0) + 1) : (comment.likes ?? 0)}',
                                      //                   fontWeight:
                                      //                       FontWeight.w400,
                                      //                   fontSize: 16.dp,
                                      //                   color: Colors.grey,
                                      //                 )
                                      //               ],
                                      //             ),
                                      //           )
                                      //         ])
                                      //       ],
                                      //     ),
                                      //     Divider(
                                      //       height: 11.dp,
                                      //     )
                                      //   ],
                                      // );
                                    }),
                              ),
                            ),
                ),

                // Table(
                //   columnWidths: const {
                //     0: FlexColumnWidth(8),
                //     1: FlexColumnWidth(2)
                //   },
                //   children: [
                //     TableRow(children: [
                //       CustomTextField(
                //         contentPadding: const EdgeInsets.symmetric(
                //             vertical: 14, horizontal: 16),
                //         hintText: "Comment",
                //         controller: homeController.commentText,
                //       ),
                //       MyRippleEffectWidget(
                //           onTap: homeController.isWriteCommentLoading.value
                //               ? null
                //               : () {
                //                   homeController.writeCommentController(
                //                       postId: widget.postId);
                //                 },
                //           child: homeController.isWriteCommentLoading.value
                //               ? const Center(
                //                   child: CircularProgressIndicator(),
                //                 )
                //               : IconWidget(
                //                   image: IconsAsset.share,
                //                   width: 45.dp,
                //                 ))
                //     ])
                //   ],
                // )
              ],
            ),
          ),
        ),


        Positioned(  bottom: 0,
          left: 0,
          right: 0,child: Padding(
            padding: const EdgeInsets.only(left: 16,right: 16,top: 4,bottom: 8),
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
                        if(widget.postType==1){
                          widget.post?.comments = widget.post!.comments!+1;

                        }
                        else{
                          widget.gallery?.comments = widget.gallery!.comments!+1;
                        }
                      }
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
            )),)
        // Positioned(
        //   bottom: 0,
        //   left: 0,
        //   right: 0,
        //   child: Padding(
        //     padding: const EdgeInsets.all(8.0),
        //     child: Table(
        //       columnWidths: const {
        //         0: FlexColumnWidth(8),
        //         1: FlexColumnWidth(2)
        //       },
        //       children: [
        //         TableRow(children: [
        //           CustomTextField(
        //             contentPadding: const EdgeInsets.symmetric(
        //                 vertical: 14, horizontal: 16),
        //             hintText: AppString().comments,
        //             controller: homeController.commentText,
        //           ),
        //           MyRippleEffectWidget(
        //               onTap: homeController.isWriteCommentLoading.value
        //                   ? null
        //                   : () {
        //                       if (homeController.commentText.text == '') {
        //                       } else {
        //                         homeController.writeCommentController(
        //                             postId: widget.postId);
        //                       }
        //                     },
        //               child: homeController.isWriteCommentLoading.value
        //                   ? const Center(
        //                       child: CircularProgressIndicator(),
        //                     )
        //                   : IconWidget(
        //                       image: IconsAsset.share,
        //                       width: 45.dp,
        //                     ))
        //         ])
        //       ],
        //     ),
        //   ),
        // )
      ],
    );
  }
}
