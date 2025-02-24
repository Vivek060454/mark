import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:path/path.dart' as path;
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mark_app/model/home_banner_model.dart';
import 'package:mark_app/model/score_card_model.dart';
import 'package:mark_app/module/camera_module/screen/face_detect_camera_screen.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/comment_list_model.dart' as data;
import 'package:mark_app/model/post_like_list_model.dart' as likeData;
import 'package:mark_app/model/post_list_model.dart' as postData;
import 'package:mark_app/utils/app_colors.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:video_compress/video_compress.dart';
import 'package:video_player/video_player.dart';
import '../../../helper/shared_preference.dart';
import '../../../helper/sql_post_data_helper.dart';
import '../../../model/common_model.dart';
import '../../../model/ou_change_model.dart';
import '../../../model/ou_model.dart';
import '../../../model/post_details_model.dart';
import '../../../model/post_list_model.dart';
import '../../bottom_navigation_bar/bottom_navigation_screen.dart';
import '../../mit/controller/mit_controller.dart';
import '../service/home_service.dart';
import '../service/post_detail_service.dart';

enum MediaSource { Image, Video }

class HomeController extends GetxController {
  RxBool isPostLoading = false.obs;
  RxInt ouId = 0.obs;

  final RxBool isExpanded = false.obs;
  var postsMap = <int, PostListData>{}.obs;
  RxBool isScoreCardLoading = false.obs;
  RxBool isChangeOuLoading = false.obs;
  var compressionProgress = 0.0.obs;
  RxBool isBannerLoading = false.obs;
  RxBool isCompressing = false.obs;
  RxBool isOuLoading = false.obs;
  Rx<OuModel> ouModel = OuModel().obs;
  RxString selectedOu = ''.obs;
  RxBool isCommentLoading = false.obs;
  RxBool isCommentOnceLoading = false.obs;
  RxInt commentCurrentPage = 1.obs;
  RxInt likeCurrentPage = 1.obs;
  RxBool commentHasMoreData = true.obs;
  RxBool isTranslated = false.obs;
  RxBool isWriteCommentLoading = false.obs;
  RxBool isPostLikeLoading = false.obs;
  RxBool isPostLikeHasMoreData = true.obs;
  Rx<PostDetailModel> postDetailModel = PostDetailModel().obs;
  var isLoadingPostDetails = false.obs;

  RxString translatedText = ''.obs;
  var loadingFiles = <bool>[];

  HomeService homeService = HomeService();

  RxList<AssetEntity> galleryMedia = <AssetEntity>[].obs;
  RxBool isLoading = true.obs;
  final ImagePicker picker = ImagePicker();
  RxBool isLoadingMedia = false.obs;

  RxBool postHasMoreData = true.obs;
  RxInt postCurrentPage = 1.obs;
  Rx<postData.PostModel> postModel = postData.PostModel().obs;
  Rx<CommonModel> createPostCommonModel = CommonModel().obs;

  Rx<OuChangesModel> ouChangesModel = OuChangesModel().obs;

  Rx<ScoreCardModel> scoreCardModel = ScoreCardModel().obs;
  Rx<HomeBannerModel> homeBannerModel = HomeBannerModel().obs;
  RxInt totalCommentPostDetail = 0.obs;
  Rx<data.CommentListModel> commentListModel = data.CommentListModel().obs;
  Rx<likeData.PostLikeListModel> postLikeListModel =
      likeData.PostLikeListModel().obs;
  final DatabaseHelperV2 _databaseHelper = DatabaseHelperV2();
  var caption = TextEditingController();
  RxDouble currentHeight = 0.0.obs;
  final TextEditingController commentText = TextEditingController();
  final MitController mitController = Get.find();
  var captionLength = 0.obs;
  var isLoadingPost = false.obs;
  RxBool isLoadingOncePost = false.obs;
  RxList<XFile> mediaFiles = <XFile>[].obs;
  RxSet<int> selectedMediaIndices = <int>{}.obs; // Track selected media indices

  // @override
  // void onInit() {
  //   super.onInit();
  //   getOuApi();
  // }

  Future<void> getPostController({required int page}) async {
    try {
      isPostLoading.value = true;
      if (page == 1) {
        postModel.value = postData.PostModel(
            postData: postData.PostData(data: <postData.PostListData>[]));
        postHasMoreData.value = true;
        isLoadingOncePost.value = true;
      }

      if (!await CheckInternetConnection().internetAvailable()) {
        // AppSnackBar.noInterNetSnackBar();

        final offlineData = await _databaseHelper.getPost();
        if (offlineData != null) {
          postModel.value = PostModel.fromJson(jsonDecode(offlineData));
        }
        isPostLoading.value = false;
        isLoadingOncePost.value = false;
        return;
      }

      if (!postHasMoreData.value) {
        // AppSnackBar.showSnackBar(
        //   title: 'No more comments available',
        //   message: 'You have reached the last page.',
        // );
        isPostLoading.value = false;
        return;
      }

      final response = await HomeService.getPostService(page: page);

      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        log("getCommentController json:--> $json");

        if (json['status'] == 'success') {
          var newComments = postData.PostModel.fromJson(json).postData;
          isLoadingOncePost.value = false;

          if (newComments?.data != null && newComments!.data!.isNotEmpty) {
            postModel.update((model) {
              model?.postData?.data?.addAll(newComments.data!);
            });

            if (newComments.nextPageUrl == null ||
                newComments.currentPage == newComments.lastPage) {
              postHasMoreData.value = false;
              if (((newComments.total ?? 0) < 10)) {
              } else {
                // AppSnackBar.showSnackBar(
                //   title: 'No more data available',
                //   message: 'You have reached the last page.',
                // );
              }
            } else {
              postCurrentPage.value = newComments.currentPage! + 1;
            }
            await _databaseHelper.clearPosts();
            await _databaseHelper.savePost(postModelToJson(postModel.value));
          } else {
            postHasMoreData.value = false;
            // AppSnackBar.showSnackBar(
            //   title: 'No data found',
            //   message: 'There are no data for this post.',
            // );
          }
        } else {
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
      } else if (response.statusCode == 500) {
        AppSnackBar.serverErrorSnackBar();
      } else if (response.statusCode == 401 || response.statusCode == 408) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: json["message"],
        );
      } else if (response.statusCode == 429) {
        log('${response.statusCode}');
      } else {
        AppSnackBar.showSnackBar(
          title: '${AppString().errorStatusCode} ${response.statusCode}',
          message: response.body,
        );
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isPostLoading.value = false;
      log("getPostController e:- $e st:- $st");
    } finally {
      isPostLoading.value = false;
    }
  }

  Future<void> getScoreCardController(int id, String? ouShortName,
      {bool showLoading = false}) async {
    try {
      if (showLoading) {
        isScoreCardLoading.value = true;
      }

      if (!await CheckInternetConnection().internetAvailable()) {
        String? storedData = await DatabaseHelperV2().getScoreCard();
        if (storedData != null) {
          final scoreCard = scoreCardModelFromJson(storedData);
          scoreCardModel.value = scoreCard;
        }
      } else {
        final response = await HomeService.getScoreCardService(id);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getScoreCardController json:--> $json");

          if (json['status'] == 'success') {
            final newScoreCard = ScoreCardModel.fromJson(json);
            scoreCardModel.value = newScoreCard;

            await DatabaseHelperV2()
                .saveScoreCard(scoreCardModelToJson(newScoreCard));
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          // Handle unauthorized or timeout cases
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (!e.toString().contains("Client is already closed")) {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("getScoreCardController e:- $e st:- $st");
    } finally {
      if (showLoading) {
        isScoreCardLoading.value = false;
      }
    }
  }

  Future<void> getHomeBannerController() async {
    try {
      isBannerLoading.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        // AppSnackBar.noInterNetSnackBar();

        final offlineData = await DatabaseHelperV2().getHomeBanner();
        if (offlineData != null) {
          final homeBanner = homeBannerModelFromJson(offlineData);
          homeBannerModel.value = homeBanner;
        }
        isBannerLoading.value = false;
        return;
      }

      final response = await HomeService.getHomeBannerService();

      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        log("getHomeBannerController json:--> $json");

        if (json['status'] == 'success') {
          final newHomeBanner = HomeBannerModel.fromJson(json);
          homeBannerModel.value = newHomeBanner;

          await DatabaseHelperV2().clearHomeBanner();
          await DatabaseHelperV2().saveHomeBanner(jsonEncode(json));
        } else {
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
      } else if (response.statusCode == 429) {
        log('${response.statusCode}');
      } else if (response.statusCode == 401 || response.statusCode == 408) {
        // final json = jsonDecode(utf8.decode(response.bodyBytes));
        // AppSnackBar.showSnackBar(
        //   title: AppString().errorWord,
        //   message: json["message"],
        // );
      } else {
        AppSnackBar.showSnackBar(
          title: '${AppString().errorStatusCode} ${response.statusCode}',
          message: response.body,
        );
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isBannerLoading.value = false;
      log("getHomeBannerController e:- $e st:- $st");
    } finally {
      isBannerLoading.value = false;
    }
  }

  Future<void> writeCommentController({
    required int postId,
  }) async {
    try {
      isWriteCommentLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isWriteCommentLoading.value = false;
      } else {
        final response = await HomeService.writeComment(
            text: commentText.value.text, postId: postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("writeCommentController json:--> $json");
          if (json['status'] == 'success') {
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.green,
            // );
            isWriteCommentLoading.value = false;
            getCommentController(postId: postId, page: 1);
            commentText.clear();
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              message: json["message"],
            );
            isWriteCommentLoading.value = false;
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          }
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isWriteCommentLoading.value = false;

      log("writeCommentController e:- $e st:- $st");
    } finally {
      isWriteCommentLoading.value = false;
    }
  }

  Future<void> getCommentController({
    required int postId,
    required int page,
  }) async {
    try {
      isCommentLoading.value = true;

      if (page == 1) {
        // Reset the comment list and pagination state
        commentListModel.value = data.CommentListModel(
          data: data.Data(data: <data.CommentListData>[]),
        );
        isCommentOnceLoading.value = true;
        commentHasMoreData.value = true;
      }

      // Check internet connection
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isCommentLoading.value = false;
        return;
      }

      // Handle no more data case
      if (!commentHasMoreData.value) {
        // AppSnackBar.showSnackBar(
        //   title: 'No more comments available',
        //   message: 'You have reached the last page.',
        // );
        isCommentLoading.value = false;
        return;
      }

      // Fetch comments from API
      final response =
          await HomeService.getCommentList(postId: postId, page: page);

      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));

        if (json['status'] == 'success') {
          var newComments = data.CommentListModel.fromJson(json).data;
          isCommentOnceLoading.value = false;
          totalCommentPostDetail.value = newComments?.total ?? 0;
          if (newComments?.data != null && newComments!.data!.isNotEmpty) {
            commentListModel.update((model) {
              model?.data?.data?.addAll(newComments.data!);
            });

            // Update pagination state
            if (newComments.nextPageUrl == null ||
                newComments.currentPage == newComments.lastPage) {
              commentHasMoreData.value = false;
              if (((newComments.total ?? 0) < 10)) {
              } else {
                // AppSnackBar.showSnackBar(
                //   title: 'No more comments available',
                //   message: 'You have reached the last page.',
                // );
              }
            } else {
              commentCurrentPage.value = newComments.currentPage! + 1;
            }
          } else {
            commentHasMoreData.value = false;
            // AppSnackBar.showSnackBar(
            //   title: 'No comments found',
            //   message: 'There are no comments for this post.',
            // );
          }
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
      } else {
        AppSnackBar.showSnackBar(
          title: '${AppString().errorStatusCode} ${response.statusCode}',
          message: response.body,
        );
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
    } finally {
      isCommentLoading.value = false;
    }
  }

  Future<void> getPostLikeListController({
    required int postId,
    required int page,
  }) async {
    try {
      isPostLikeLoading.value = true;

      if (page == 1) {
        postLikeListModel.value = likeData.PostLikeListModel(
          data: likeData.LikeData(data: <likeData.PostLikeList>[]),
        );
        isPostLikeHasMoreData.value = true;
      }
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isPostLikeHasMoreData.value = false;
        return;
      }

      if (!isPostLikeHasMoreData.value) {
        // AppSnackBar.showSnackBar(
        //   title: 'No more like available',
        //   message: 'You have reached the last page.',
        // );
        isPostLikeLoading.value = false;
        return;
      }

      final response = await HomeService.getLikeList(postId: postId);

      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));

        if (json['status'] == 'success') {
          var newComments = likeData.PostLikeListModel.fromJson(json).data;

          if (newComments?.data != null && newComments!.data!.isNotEmpty) {
            postLikeListModel.update((model) {
              model?.data?.data?.addAll(newComments.data!);
            });

            if (newComments.nextPageUrl == null ||
                newComments.currentPage == newComments.lastPage) {
              isPostLikeHasMoreData.value = false;

              if (((newComments.total ?? 0) < 10)) {
              } else {
                // AppSnackBar.showSnackBar(
                //   title: 'No more like available',
                //   message: 'You have reached the last page.',
                // );
              }
            } else {
              likeCurrentPage.value = newComments.currentPage! + 1;
            }
          } else {
            isPostLikeHasMoreData.value = false;
            // AppSnackBar.showSnackBar(
            //   title: 'No like found',
            //   message: 'There are no like for this post.',
            // );
          }
        } else {
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
      } else if (response.statusCode == 429) {
        log('${response.statusCode}');
      } else {
        AppSnackBar.showSnackBar(
          title: '${AppString().errorStatusCode} ${response.statusCode}',
          message: response.body,
        );
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isPostLikeLoading.value = false;
      log("getPostListController e:- $e st:- $st");
    } finally {
      isPostLikeLoading.value = false;
    }
  }

  Future<void> likePostController({
    required int postId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await HomeService.likePost(postId: postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getPostListController json:--> $json");
          if (json['status'] == 'success') {
            // postLikeListModel.value = PostLikeListModel.fromJson(json);
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.green,
            // );
          } else {
            if (json['message'] != 'Post already liked.') {
              AppSnackBar.showSnackBar(
                title: AppString().errorWord,
                message: json["message"],
              );
            }
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("getPostListController e:- $e st:- $st");
    } finally {}
  }

  Future<void> sharePostController({
    required int postId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await HomeService.sharePost(postId: postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("sharePostController json:--> $json");
          if (json['status'] == 'success') {
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("sharePostController e:- $e st:- $st");
    } finally {}
  }

  Future<void> deletePostController({
    required int postId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await HomeService.deletePost(postId: postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("deletePostController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              // isFromHomeOrSharePost: true,
              title: AppString().success,
              message: json["message"],
              backgroundColor: AppColors.green,
            );
            getPostController(page: 1);
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("deletePostController e:- $e st:- $st");
    } finally {}
  }

  Future<void> reportPostController({
    required int postId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await HomeService.reportPost(postId: postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("reportPostController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              // isFromHomeOrSharePost: true,
              title: AppString().success,
              message: json["message"],
              backgroundColor: AppColors.green,
            );
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("reportPostController e:- $e st:- $st");
    } finally {}
  }

  Future<void> reportCommentController({
    required int commentId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await HomeService.reportComment(commentId: commentId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("reportCommentController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              // isFromHomeOrSharePost: true,
              title: AppString().success,
              message: json["message"],
              backgroundColor: AppColors.green,
            );
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("reportCommentController e:- $e st:- $st");
    } finally {}
  }

  Future<void> ouChangeController({
    required int id,
  }) async {
    try {
      isChangeOuLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isChangeOuLoading.value = false;
      } else {
        final response = await HomeService.ouChangeApi(id: id);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("ouChangeController json:--> $json");
          if (json['status'] == 'success') {
            ouChangesModel.value = OuChangesModel.fromJson(json);
            AppSharedPreference.setOuShortName(
                ouChangesModel.value.ouData?.acronynms ?? '');

            log('messageOu/////${ouChangesModel.value.ouData?.acronynms ?? ''}');

            AppSharedPreference.setOuLongName(
                ouChangesModel.value.ouData?.name ?? '');
            AppSharedPreference.setOuColorCode(
                ouChangesModel.value.ouData?.colorCode ?? '');
            AppSharedPreference.setOnlineOuImage(
                ouChangesModel.value.ouData?.image ?? '');

            isChangeOuLoading.value = false;
            AppSnackBar.showSnackBar(
              // isFromHomeOrSharePost: true,
              title: AppString().success,
              message: json["message"],
              backgroundColor: AppColors.green,
            );
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isChangeOuLoading.value = false;
      log("ouChangeController e:- $e st:- $st");
    } finally {
      isChangeOuLoading.value = false;
    }
  }

  Future<void> disLikePostController({
    required int postId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await HomeService.disLikePost(postId: postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("disLikePostController json:--> $json");
          if (json['status'] == 'success') {
            // postLikeListModel.value = PostLikeListModel.fromJson(json);
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.green,
            // );
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("disLikePostController e:- $e st:- $st");
    } finally {}
  }

  Future<void> likeCommentController({
    required int commentId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response =
            await HomeService.commentLikePost(commentId: commentId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("likeCommentController json:--> $json");
          if (json['status'] == 'success') {
            // postLikeListModel.value = PostLikeListModel.fromJson(json);
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.green,
            // );
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("likeCommentController e:- $e st:- $st");
    } finally {}
  }

  Future<void> disLikeCommentController({
    required int commentId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response =
            await HomeService.commentDisLikePost(commentId: commentId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("disLikeCommentController json:--> $json");
          if (json['status'] == 'success') {
            // postLikeListModel.value = PostLikeListModel.fromJson(json);
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.green,
            // );
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("disLikeCommentController e:- $e st:- $st");
    } finally {}
  }

  Future<void> deleteCommentController({
    required int commentId,
    required int postId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response =
            await HomeService.deleteCommentPost(commentId: commentId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("deleteCommentController json:--> $json");
          if (json['status'] == 'success') {
            // postLikeListModel.value = PostLikeListModel.fromJson(json);
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.green,
            // );
            getCommentController(postId: postId, page: 1);
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("deleteCommentController e:- $e st:- $st");
    } finally {}
  }

  Future<void> getPostDetailsController(int postId) async {
    try {
      isLoadingPostDetails.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        isLoadingPostDetails.value = false;
      } else {
        final response = await PostDetailService.getPostDetailService(postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getPostDetailsController json:--> $json");
          if (json['status'] == 'success') {
            final data = PostDetailModel.fromJson(json);
            postDetailModel.value = data;
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isLoadingPostDetails.value = false;
      log("getPostDetailsController e:- $e st:- $st");
    } finally {
      isLoadingPostDetails.value = false;
    }
  }

  // Future<void> pickMedia() async {
  //   try {
  //     // Check and request permissions
  //     final bool permissionsGranted = await _checkAndRequestPermissions();
  //     final PermissionState permission = await PhotoManager.requestPermissionExtend();
  //     // if (!permissionsGranted) {
  //     //   Get.snackbar(
  //     //     'Permission Denied',
  //     //     'Storage and Camera permissions are required to pick media.',
  //     //   );
  //     //   return;
  //     // }
  //
  //     // Check media file limit
  //     if (mediaFiles.length >= 20) {
  //       Get.snackbar(
  //         'Limit Reached',
  //         'You can only pick up to 20 media files.',
  //       );
  //       return;
  //     }
  //
  //     // Show media source dialog
  //     final MediaSource? selectedSource = await _showMediaSourceDialog();
  //     if (selectedSource == null) return; // User canceled
  //
  //     List<XFile>? pickedFiles;
  //     XFile? pickedFile;
  //
  //     // Handle image or video selection
  //     if (selectedSource == MediaSource.Image) {
  //       pickedFiles = await _picker.pickMultiImage();
  //     } else if (selectedSource == MediaSource.Video) {
  //       pickedFile = await _picker.pickVideo(source: ImageSource.gallery);
  //     }
  //
  //     // Validate the picked file
  //     if (pickedFiles != null && pickedFiles.isNotEmpty) {
  //       for (XFile file in pickedFiles) {
  //         final bool isValid = await _validateMediaFile(file);
  //         if (isValid) {
  //           mediaFiles.add(file); // Add only valid files
  //         }
  //       }
  //       // if (!isValid) return;
  //
  //       // Add the picked file to the list
  //       loadingFiles.add(true);
  //       mediaFiles.addAll(pickedFiles ?? []);
  //       // Update UI state
  //       loadingFiles[mediaFiles.length - 1] = false;
  //       update();
  //
  //       // Get.snackbar(
  //       //   'Success',
  //       //   'Media picked successfully!',
  //       // );
  //     } else {
  //       // Get.snackbar(
  //       //   'No Media Selected',
  //       //   'You did not select any media.',
  //       // );
  //     }
  //   } catch (e) {
  //     Get.snackbar(
  //       'Error',
  //       'Failed to pick media. Please try again.',
  //     );
  //   }
  // }
  /// Pick media (Images or Video)
  Future<void> pickMedia() async {
    try {
      final bool permissionsGranted = await _checkAndRequestPermissions();
      final PermissionState permission =
          await PhotoManager.requestPermissionExtend();
      // if (!permissionsGranted) {
      //   Get.snackbar(
      //     'Permission Denied',
      //     'Storage and Camera permissions are required to pick media.',
      //   );
      //   return;
      // }
      // Prevent selecting more than 20 files
      if (mediaFiles.length >= 20) {
        Get.snackbar(AppString().limitReached,
            AppString().youCanOnlyPickUpTo20MediaFiles);
        return;
      }

      // Ask user to select Image or Video
      final MediaSource? selectedSource = await _showMediaSourceDialog();
      if (selectedSource == null) return; // User canceled

      List<File>? pickedFiles;
      FilePickerResult? result;

      // Pick images or video based on selection
      if (selectedSource == MediaSource.Image) {
        result = await FilePicker.platform.pickFiles(
          type: FileType.image,
          allowMultiple: true,
        );
        if (result != null || result!.files.isNotEmpty) {
          pickedFiles = result.paths.map((path) => File(path!)).toList();
        }
      } else if (selectedSource == MediaSource.Video) {
        Get.snackbar('video', 'video start');
        // pickedFile = await _picker.pickVideo(source: ImageSource.gallery);
        if (Platform.isIOS) {
          result = await FilePicker.platform.pickFiles(
              type: FileType.custom,
              allowMultiple: true,
              allowedExtensions: ['mp4', 'mkv', 'webm', 'mov']);
        } else {
          result = await FilePicker.platform.pickFiles(
            type: FileType.video,
            allowMultiple: true,
          );
        }
        Get.snackbar('video', 'video done');
        if (result != null || result!.files.isNotEmpty) {
          pickedFiles = result.paths.map((path) => File(path!)).toList();
        }
        Get.snackbar('video', 'video added');
      }

      // Validate & Add Images
      if (pickedFiles != null && pickedFiles.isNotEmpty) {
        for (File file in pickedFiles) {
          final bool isValid = await _validateMediaFile(XFile(file.path));
          if (isValid) {
            mediaFiles.add(XFile(file.path)); // Add only valid images
          }
        }
      }
      Get.snackbar('video', 'video validated');
      // Validate & Add Video
      // if (pickedFile != null) {
      //   final bool isValid = await _validateMediaFile(pickedFile);
      //   if (isValid) {
      //     mediaFiles.add(pickedFile);
      //   }
      // }

      update(); // Update UI
      Get.snackbar('video', 'UI updated');
    } catch (e) {
      Get.snackbar(AppString().errorWord,
          '${AppString().failedToPickMediaPleaseTryAgain}$e');
    }
  }

// Helper to check and request permissions
  Future<bool> _checkAndRequestPermissions() async {
    final PermissionStatus storagePermission = await Permission.storage.status;
    final PermissionStatus cameraPermission = await Permission.camera.status;
    final PermissionStatus photoPermission = await Permission.photos.status;
    final PermissionState permission =
        await PhotoManager.requestPermissionExtend();
    if (storagePermission.isGranted && cameraPermission.isGranted) {
      return true;
    }

    final Map<Permission, PermissionStatus> statuses = await [
      Permission.storage,
      Permission.camera,
    ].request();

    return statuses[Permission.storage] == PermissionStatus.granted &&
        statuses[Permission.camera] == PermissionStatus.granted;
  }

// Helper to validate picked media files
  Future<bool> _validateMediaFile(XFile pickedFile) async {
    final file = File(pickedFile.path);
    final fileSize = await file.length();

    // Check if the file is a video
    if (pickedFile.path.endsWith('.mp4') ||
        pickedFile.path.endsWith('.mkv') ||
        pickedFile.path.endsWith('.mov') ||
        pickedFile.path.endsWith('.webm')) {
      // Validate file size
      // if (fileSize > 20 * 1024 * 1024) {
      //   Get.snackbar(
      //       AppString().fileTooLarge, AppString().videosMustBeLessThan20MB);
      //   return false;
      // }

      // Validate video duration
      final videoDuration = await _getVideoDuration(file.path);
      // if (videoDuration.inMinutes > 10) {
      //   Get.snackbar(
      //     AppString().videoTooLong,
      //     AppString().videosMustBeLessThan10MinutesLong,
      //   );
      //   return false;
      // }
    }

    return true; // Valid media file
  }

// Helper to get video duration
  Future<Duration> _getVideoDuration(String path) async {
    final videoPlayerController = VideoPlayerController.file(File(path));
    await videoPlayerController.initialize();
    final duration = videoPlayerController.value.duration;
    videoPlayerController.dispose();
    return duration;
  }

  Future<MediaSource?> _showMediaSourceDialog() async {
    return await showDialog<MediaSource>(
      context: Get.context!,
      builder: (context) => AlertDialog(
        title: const Text('Select Media Type'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(AppString().image),
              onTap: () => Navigator.of(context).pop(MediaSource.Image),
            ),
            ListTile(
              title: Text(AppString().video),
              onTap: () => Navigator.of(context).pop(MediaSource.Video),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> postContentController() async {
    if (caption.text.isEmpty && mediaFiles.isEmpty) {
      AppSnackBar.showSnackBar(
        title: AppString().errorWord,
        message: AppString().pleaseAddACaptionOrMediaToPost,
      );
      return;
    }

    try {
      isLoadingPost.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        await _databaseHelper.savePendingPost({
          'caption': caption.text,
          'mediaFiles': mediaFiles.map((file) => file.path).toList(),
        });
        Get.toNamed(Routes.bottomNavigationScreen);

        AppSnackBar.showSnackBar(
          title: AppString().offlineMode,
          message: AppString().postSavedLocallyAndWillBeUploadedWhenOnline,
          backgroundColor: AppColors.primaryColor1,
        );

        isLoadingPost.value = false;
        return;
      }

      final response = await HomeService.createPost(
        caption: caption.text,
        mediaFiles: mediaFiles,
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        log("postContentController json:--> $json");

        if (json['status'] == 'success') {
          AppSnackBar.showSnackBar(
              title: AppString().success,
              message: json["message"],
              backgroundColor: AppColors.green,
              isFromHomeOrSharePost: true);
          clearFields();
          selectedTab.value = 0;
          Get.offAllNamed(Routes.bottomNavigationScreen);
        } else {
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
          log('////1${response.bodyBytes}${json["message"]}');
          log('////1${response.bodyBytes}${json["message"]}');
        }
      } else if (response.statusCode == 500) {
        AppSnackBar.serverErrorSnackBar();
        log('////12${response.bodyBytes}');
      } else if (response.statusCode == 401 || response.statusCode == 408) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: json["message"],
        );
        log('////13${response.bodyBytes}');
      } else if (response.statusCode == 429) {
        log('${response.statusCode}');
        log('////14$json');
      } else {
        AppSnackBar.showSnackBar(
          title: '${AppString().errorStatusCode} ${response.statusCode}',
          message: response.body,
        );
        log('////15${response.body}${response.statusCode}');
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
        log('////1${json}');
      }
      log("postContentController error: $e $st");
    } finally {
      isLoadingPost.value = false;
    }
  }

  Future<void> postEditContentController(int postId) async {
    if (caption.text.isEmpty && mediaFiles.isEmpty) {
      AppSnackBar.showSnackBar(
        title: AppString().errorWord,
        message: AppString().pleaseAddACaptionOrMediaToPost,
      );
      return;
    }

    try {
      isLoadingPost.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        await _databaseHelper.saveEditPendingPost({
          'post_id': postId,
          'caption': caption.text,
          'mediaFiles': mediaFiles.map((file) => file.path).toList(),
        });
        Get.toNamed(Routes.bottomNavigationScreen);

        AppSnackBar.showSnackBar(
          title: AppString().offlineMode,
          message: AppString().postSavedLocallyAndWillBeUploadedWhenOnline,
          backgroundColor: AppColors.primaryColor1,
        );

        isLoadingPost.value = false;
        return;
      }

      final response = await HomeService.editPost(
        postId: postId,
        caption: caption.text,
        mediaFiles: mediaFiles,
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        log("postEditContentController json:--> $json");

        if (json['status'] == 'success') {
          AppSnackBar.showSnackBar(
            // isFromHomeOrSharePost: true,
            title: AppString().success,
            message: json["message"],
            backgroundColor: AppColors.green,
          );

          clearFields();
          selectedTab.value = 0;

          Get.offAllNamed(Routes.bottomNavigationScreen);
        } else {
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
      } else if (response.statusCode == 500) {
        AppSnackBar.serverErrorSnackBar();
      } else if (response.statusCode == 401 || response.statusCode == 408) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: json["message"],
        );
      } else if (response.statusCode == 429) {
        log('${response.statusCode}');
      } else {
        AppSnackBar.showSnackBar(
          title: '${AppString().errorStatusCode} ${response.statusCode}',
          message: response.body,
        );
      }
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      log("postEditContentController error: $e $st");
    } finally {
      isLoadingPost.value = false;
    }
  }

  Future<void> syncOfflinePosts() async {
    if (!await CheckInternetConnection().internetAvailable()) return;

    List<Map<String, dynamic>> pendingPosts =
        await _databaseHelper.getPendingPosts();

    for (var post in pendingPosts) {
      final response = await HomeService.createPost(
        caption: post['caption'],
        mediaFiles: (post['mediaFiles'] as List<dynamic>)
            .map((path) => XFile(path))
            .toList(),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['status'] == 'success') {
          await _databaseHelper.removePendingPost(post['caption']);
          AppSnackBar.showSnackBar(
            // isFromHomeOrSharePost: true,
            title: AppString().success,
            message: AppString().offlinePostUploadedSuccessfully,
            backgroundColor: AppColors.green,
          );
        }
      }
    }
  }

  Future<void> syncOfflineEditPosts() async {
    if (!await CheckInternetConnection().internetAvailable()) return;

    List<Map<String, dynamic>> pendingEditPosts =
        await _databaseHelper.getEditPendingPosts();

    for (var post in pendingEditPosts) {
      final response = await HomeService.editPost(
        postId: post['post_id'],
        caption: post['caption'],
        mediaFiles: (post['mediaFiles'] as List<dynamic>)
            .map((path) => XFile(path))
            .toList(),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['status'] == 'success') {
          await _databaseHelper.removeEditPendingPost(post['caption']);
          AppSnackBar.showSnackBar(
            // isFromHomeOrSharePost: true,
            title: AppString().success,
            message: AppString().offlinePostUploadedSuccessfully,
            backgroundColor: AppColors.green,
          );
        }
      }
    }
  }

  Future<void> translateComment(int index) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        return;
      }

      var comment = commentListModel.value.data?.data?[index];

      if (comment != null) {
        if (!(comment.isTranslated ?? false)) {
          final translatedText =
              await HomeService.translateText(comment.text ?? '', 'en');

          if (translatedText != null) {
            comment.translatedText = translatedText;
            comment.isTranslated = true;
          } else {
            comment.translatedText = 'Translation failed';
            comment.isTranslated = false;
          }
        } else {
          comment.translatedText = '';
          comment.isTranslated = false;
        }

        commentListModel.update((model) {
          model?.data?.data?[index] = comment;
        });
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: AppString().unableToFindCommentAtThisIndex,
        );
      }
    } on SocketException {
      AppSnackBar.noInterNetSnackBar();
    } catch (e, st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: '${AppString().anUnexpectedErrorOccurred} $e',
        );
      }
    }
  }

  void resetTranslationStates() {
    commentListModel.update((model) {
      model?.data?.data?.forEach((comment) {
        comment.isTranslated = false;
        comment.translatedText = '';
      });
    });
  }

  void toggleTranslation() {
    isTranslated.value = !isTranslated.value;
  }

  void clearFields() {
    caption.clear();
    mediaFiles.clear();
    selectedMediaIndices.clear();
    update();
  }

  void removeMedia(File selectedFile) {
    // if (selectedMediaIndices.contains(galleryIndex)) {
    //   selectedMediaIndices.remove(galleryIndex);
    // }
    mediaFiles.removeWhere((file) => file.path == selectedFile.path);
    update();
  }

  Future<void> fetchGalleryMedia() async {
    final PermissionState permission =
        await PhotoManager.requestPermissionExtend();
    if (permission.isAuth) {
      List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
        onlyAll: true,
        type: RequestType.common,
      );

      if (albums.isNotEmpty) {
        final List<AssetEntity> media =
            await albums.first.getAssetListPaged(page: 0, size: 100);
        galleryMedia.assignAll(media);
        isLoading.value = false;
      }
    } else {
      PhotoManager.openSetting();
    }
  }

  // void handleGallerySelection(int index, File selectedFile) async {
  //   const int maxFiles = 20;
  //   const int maxVideoDuration = 600;
  //
  //   if (selectedMediaIndices.contains(index)) {
  //     selectedMediaIndices.remove(index);
  //     mediaFiles.removeWhere((file) => file.path == selectedFile.path);
  //     log('Removed media at index: $index');
  //   } else {
  //     if (mediaFiles.length >= maxFiles) {
  //       AppSnackBar.showSnackBar(
  //         title: "Limit Reached",
  //         message: "You can select up to $maxFiles files only.",
  //       );
  //       return;
  //     }
  //
  //     if (_isVideo(selectedFile.path)) {
  //       final videoDuration = await _getVideoDuration(selectedFile.path);
  //       if (videoDuration > maxVideoDuration) {
  //         AppSnackBar.showSnackBar(
  //           title: "Video Too Long",
  //           message: "Videos should be less than 10 minutes.",
  //         );
  //         return;
  //       }
  //     }
  //
  //     selectedMediaIndices.add(index);
  //     mediaFiles.add(XFile(selectedFile.path));
  //     log('Added media at index: $index');
  //   }
  //
  //   update(); // Notify UI to refresh
  // }
  // Future<int> _getVideoDuration(String filePath) async {
  //   final MediaInfo? mediaInfo = await VideoCompress.getMediaInfo(filePath);
  //   return (mediaInfo?.duration ?? 0) ~/ 1000;
  // }

  Future<void> loadExistingMedia(List<String> mediaList) async {
    isLoadingMedia.value = true; // Start loading
    mediaFiles.clear(); // Clear existing media if needed

    for (String media in mediaList) {
      if (media.startsWith("http")) {
        XFile? downloadedFile = await downloadMedia(media);
        if (downloadedFile != null) {
          mediaFiles.add(downloadedFile);
        }
      } else {
        mediaFiles.add(XFile(media));
      }
    }

    isLoadingMedia.value = false; // Done loading
  }

  Future<XFile?> downloadMedia(String url) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final fileName = url.split('/').last; // Extract file name
      final filePath = '${tempDir.path}/$fileName';

      // Check if it's already downloaded
      if (File(filePath).existsSync()) {
        return XFile(filePath);
      }

      // Download the media
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        return XFile(filePath);
      } else {
        log("Failed to download media: ${response.statusCode}");
      }
    } catch (e) {
      log("Error downloading media: $e");
    }
    return null;
  }

  Future<void> chooseMediaSource(BuildContext context) async {
    final mediaSource = await showDialog<MediaSource>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppString().chooseMediaType),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, MediaSource.Image),
            child: Text(AppString().image),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, MediaSource.Video),
            child: Text(AppString().video),
          ),
        ],
      ),
    );

    if (mediaSource != null) {
      if (mediaSource == MediaSource.Image) {
        try {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      const FaceDetectCameraScreen(checkRoutes: 2)));
          // Get.to(() => const FaceDetectCameraScreen(checkRoutes: 2));
        } catch (e) {
          log('$e');
        }
        // pickImageFromCamera();
      } else if (mediaSource == MediaSource.Video) {
        pickVideoFromCamera();
      }
    }
  }

  Future<void> pickImageFromCamera() async {
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      // mediaFiles.add(XFile(pickedFile.path));
      File? compressed1File = await mitController.testCompressAndGetFile(
          File(pickedFile.path),
          '${mitController.directoryPath.value}/${DateTime.now().millisecondsSinceEpoch}.${pickedFile.path.split('.').last}');

      // Navigator.pop(context);

      mediaFiles.add(XFile(compressed1File?.path ?? ''));

      Get.toNamed(Routes.createPostBottomSheet);
    }
  }

  // Future<void> pickVideoFromCamera() async {
  //   final XFile? pickedFile =
  //       await picker.pickVideo(source: ImageSource.camera);
  //
  //   if (pickedFile != null) {
  //     try {
  //       // final MediaInfo? compressedVideo = await VideoCompress.compressVideo(
  //       //   pickedFile.path,
  //       //   quality: VideoQuality.MediumQuality, // Adjust quality as needed
  //       //   deleteOrigin: false, // Keep original file
  //       // );
  //
  //       // if (compressedVideo != null && compressedVideo.file != null) {
  //       //   mediaFiles.add(XFile(compressedVideo.file!.path));
  //       //   log("Video compression successful: ${compressedVideo.file!.path}");
  //       // } else {
  //       //   log("Video compression failed");
  //       // }
  //
  //       mediaFiles.add(XFile(pickedFile.path));
  //     } catch (e) {
  //       log("Video compression error: $e");
  //       AppSnackBar.showSnackBar(
  //         title: AppString().errorWord,
  //         message: AppString().failedToCompressVideo,
  //       );
  //     } finally {
  //       // Get.back();
  //       // Get.toNamed(Routes.createPostBottomSheet);
  //     }
  //   }
  // }
  Future<void> pickVideoFromCamera() async {
    try {
      // Check & Request Camera Permission
      final PermissionStatus cameraPermission =
          await Permission.camera.request();

      // if (!cameraPermission.isGranted) {
      //   log("Camera permission denied.");
      //   AppSnackBar.showSnackBar(
      //     title: "Permission Denied",
      //     message: "Please enable camera access in settings.",
      //   );
      //   return;
      // }

      Get.snackbar("Debug", "Opening camera...",
          duration: Duration(seconds: 3));

      // Pick video from camera
      final XFile? pickedFile =
          await picker.pickVideo(source: ImageSource.camera);

      if (pickedFile == null) {
        Get.snackbar("Debug", "No video selected.",
            duration: Duration(seconds: 3));
        return;
      }

      log("Video picked: ${pickedFile.path}");

      // Add video to mediaFiles
      mediaFiles.add(XFile(pickedFile.path));

      // UI Update
      update();

      Get.snackbar("Success", "Video added successfully${pickedFile.path}",
          duration: Duration(seconds: 3));
    } on PlatformException catch (e) {
      log("PlatformException: ${e.message}");
      AppSnackBar.showSnackBar(
        title: "Error",
        message: "Failed to capture video: ${e.message}",
      );
    } catch (e, stackTrace) {
      log("Unexpected error: $e");
      log("Stack Trace: $stackTrace");
      AppSnackBar.showSnackBar(
        title: "Error",
        message: "An unexpected error occurred $e.",
      );
    }
  }

  Future<void> compressAndProceed(bool edit, int? postId) async {
    isCompressing.value = true;
    compressionProgress.value = 0.0; // Reset progress

    try {
      List<File> compressedFiles = [];
      int totalFiles = mediaFiles.length;

      for (int i = 0; i < mediaFiles.length; i++) {
        XFile media = mediaFiles[i];
        String filePath = media.path;

        if (_isImage(filePath)) {
          File? compressedImage = await _compressImage(filePath);
          if (compressedImage != null) {
            compressedFiles.add(compressedImage);
          }
        } else if (_isVideo(filePath)) {
          File? compressedVideo = await _compressVideo(filePath);
          if (compressedVideo != null) {
            compressedFiles.add(compressedVideo);
          }
        }

        // Update progress based on completed files
        compressionProgress.value = ((i + 1) / totalFiles) * 100;
      }

      log("Compression completed. Total compressed files: ${compressedFiles.length}");
      if (edit) {
        postEditContentController(postId ?? 0);
      } else {
        postContentController();
      }
      // Get.toNamed(Routes.createPostBottomSheet, arguments: compressedFiles);
    } catch (e) {
      log("Compression error: $e");
      AppSnackBar.showSnackBar(
        title: AppString().errorWord,
        message: AppString().failedToCompressMedia,
      );
    } finally {
      isCompressing.value = false;
    }
  }

  bool _isImage(String path) =>
      path.endsWith('.jpg') ||
      path.endsWith('.jpeg') ||
      path.endsWith('.png') ||
      path.endsWith('.svg');

  bool _isVideo(String path) =>
      path.endsWith('.mp4') ||
      path.endsWith('.mkv') ||
      path.endsWith('.webm') ||
      path.endsWith('.mov');

  Future<File?> _compressImage(String filePath) async {
    try {
      final targetPath = path.join(
        path.dirname(filePath),
        '${path.basenameWithoutExtension(filePath)}_compressed${path.extension(filePath)}',
      );

      final compressedFile = await FlutterImageCompress.compressAndGetFile(
        filePath,
        targetPath,
        quality: 70,
      );

      return compressedFile != null ? File(compressedFile.path) : null;
    } catch (e) {
      log("Image compression failed: $e");
      return null;
    }
  }

  Future<File?> _compressVideo(String filePath) async {
    try {
      final MediaInfo? compressedVideo = await VideoCompress.compressVideo(
        filePath,
        quality: VideoQuality.MediumQuality,
        deleteOrigin: false,
      );

      return compressedVideo?.file;
    } catch (e) {
      log("Video compression failed: $e");
      return null;
    }
  }

  Future<void> getOuApi() async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isOuLoading.value = false;
      } else {
        final response = await HomeService.getOuService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getOuApi json:--> $json");
          if (json['status'] == 'success') {
            ouModel.value = OuModel.fromJson(json);
            if (ouModel.value.data != null && ouModel.value.data!.isNotEmpty) {
              final String? savedOu = AppSharedPreference.getOuShortName;

              OuList matchingOu = ouModel.value.data!.firstWhere(
                (ou) => ou.acronyms == savedOu,
                orElse: () => ouModel.value.data!.first,
              );

              AppSharedPreference.setOuShortName(matchingOu.acronyms ?? '');

              AppSharedPreference.setOnlineOuImage(matchingOu.image ?? '');

              selectedOu.value = matchingOu.acronyms ?? '';
              ouId.value = matchingOu.id ?? 0;
            } else {
              selectedOu.value = "";
              ouId.value = 0;
            }
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          }
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: AppString().errorWord,
        message: e.toString(),
      );
      isOuLoading.value = false;

      log("getOuApi e:- $e st:- $st");
    } finally {
      isOuLoading.value = false;
    }
  }

  void setPosts(List<PostListData> posts) {
    postsMap.clear();
    for (var post in posts) {
      postsMap[post.id!] = post;
    }
  }

  void updateLikes(int postId, bool isLiked) {
    if (postsMap.containsKey(postId)) {
      var post = postsMap[postId]!;
      int newLikesCount = (post.likes ?? 0) + (isLiked ? 1 : -1);
      postsMap[postId] = post.copyWith(
        isLikesByAuthUser: isLiked ? 1 : 0,
        likes: newLikesCount.clamp(0, double.infinity).toInt(),
      );
    }
  }

  void updateComments(int postId, int newCommentCount) {
    if (postsMap.containsKey(postId)) {
      var post = postsMap[postId]!;
      postsMap[postId] = post.copyWith(comments: newCommentCount);
    }
  }

  void updateShares(int postId) {
    if (postsMap.containsKey(postId)) {
      var post = postsMap[postId]!;
      postsMap[postId] = post.copyWith(shares: (post.shares ?? 0) + 1);
    }
  }
}
