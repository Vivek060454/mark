import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/argument_helper_model.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/comment_list_model.dart' as data;
import 'package:mark_app/model/login_model.dart';
import 'package:mark_app/model/post_like_list_model.dart';
import 'package:mark_app/model/post_list_model.dart';
import 'package:mark_app/utils/app_colors.dart';

import '../service/home_service.dart';

class HomeController extends GetxController {
  RxBool isPostLoading = false.obs;
  RxBool isCommentLoading = false.obs;
  RxBool isPostLikeLoading = false.obs;

  RxInt commentCurrentPage = 1.obs;
  RxBool commentHasMoreData = true.obs;
  Rx<PostModel> postModel = PostModel().obs;
  Rx<data.CommentListModel> commentListModel = data.CommentListModel().obs;
  Rx<PostLikeListModel> postLikeListModel = PostLikeListModel().obs;

  TextEditingController commentText = TextEditingController();

  Future<void> getPostController({int page = 1}) async {
    try {
      isPostLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isPostLoading.value = false;
      } else {
        final response = await HomeService.getPostService(page: page,);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getPostController json:--> $json");
          if (json['status'] == 'success') {
            postModel.value = PostModel.fromJson(json);
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
        } else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      isPostLoading.value = false;
      log("getPostController e:- $e st:- $st");
    } finally {
      isPostLoading.value = false;
    }
  }

  Future<void> getCommentController({
    int page = 1,
    required int postId,
  }) async {
    try {
      isCommentLoading.value = true;
      if (page == 1) {
        commentListModel.value = data.CommentListModel(data: data.Data(data:<data.CommentListData> []  ));
        commentHasMoreData.value = true;
      }

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isCommentLoading.value = false;
      } else {
        final response = await HomeService.getCommentList(postId: postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getCommentController json:--> $json");
          if (json['status'] == 'success') {
            var newComments = data.CommentListModel.fromJson(json).data;

            if (newComments?.data != null && newComments!.data!.isNotEmpty) {
              commentListModel.update((model) {
                model?.data?.data?.addAll(newComments.data!);
              });

              commentHasMoreData.value = newComments.nextPageUrl != null;
            } else {
              commentHasMoreData.value = false;
            }
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );

          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
        } else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      commentHasMoreData.value = false;
      isCommentLoading.value = false;
      log("getCommentController e:- $e st:- $st");
    } finally {
      isCommentLoading.value = false;
    }
  }

  Future<void> getPostLikeListController({
    required int postId,
  }) async {
    try {
      isPostLikeLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isPostLikeLoading.value = false;
      } else {
        final response = await HomeService.getLikeList(postId: postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getPostListController json:--> $json");
          if (json['status'] == 'success') {
            postLikeListModel.value = PostLikeListModel.fromJson(json);
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.green,
            // );
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
        } else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      isPostLikeLoading.value = false;
      log("getPostListController e:- $e st:- $st");
    } finally {
      isPostLikeLoading.value = false;
    }
  }

  Future<void> writeCommentController({
    required int postId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await HomeService.writeComment(
            text: commentText.value.text, postId: postId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("writeCommentController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
            commentText.clear();
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          }
        } else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      log("writeCommentController e:- $e st:- $st");
    } finally {}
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
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
        } else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      log("getPostListController e:- $e st:- $st");
    } finally {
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
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
        } else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      log("disLikePostController e:- $e st:- $st");
    } finally {
    }
  }

  Future<void> likeCommentController({
    required int commentId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await HomeService.commentLikePost(commentId: commentId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("likeCommentController json:--> $json");
          if (json['status'] == 'success') {
            // postLikeListModel.value = PostLikeListModel.fromJson(json);
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
        } else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      log("likeCommentController e:- $e st:- $st");
    } finally {
    }
  }

  Future<void> disLikeCommentController({
    required int commentId,
  }) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
      } else {
        final response = await HomeService.commentDisLikePost(commentId: commentId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("disLikeCommentController json:--> $json");
          if (json['status'] == 'success') {
            // postLikeListModel.value = PostLikeListModel.fromJson(json);
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
        } else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      log("disLikeCommentController e:- $e st:- $st");
    } finally {
    }
  }


}
