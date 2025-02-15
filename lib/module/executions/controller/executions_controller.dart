import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/gallery_model.dart' as data;
import 'package:mark_app/module/executions/service/executions_service.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';

import '../../../model/hashtag_model.dart';
import '../../../model/ou_model.dart';

class ExecutionsController extends GetxController {
  /// get gallery
RxBool isGalleryOnceLoading = false.obs;
  RxBool isGalleryLoading = false.obs;
  RxBool isOuLoading = false.obs;
  RxBool isHashTagLoading = false.obs;
  RxInt isGalleryApiCalled = 0.obs;
  RxInt selectedIndexOu = 0.obs;
  Rxn<int> selectedHashtagIndexDaysOu = Rxn<int>();
  Rxn<int> selectedHashtagIndexOu = Rxn<int>();
  Rxn<String> selectedQuery = Rxn<String>();


  RxBool galleryHasMoreData = true.obs;
  RxInt galleryCurrentPage = 1.obs;

  Rx<HashtagModel> hashtagModel = HashtagModel().obs;

  Rx<data.GalleryModel> galleryModel = data.GalleryModel().obs;
  Rx<OuModel> ouModel = OuModel().obs;
  ScrollController scrollControllerOu = ScrollController();
  ScrollController scrollControllerHashtag = ScrollController();


  void scrollList() {
    if (scrollControllerOu.hasClients) {
      scrollControllerOu.animateTo(
        scrollControllerOu.offset + 100, // Adjust as needed
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void scrollHashtagList() {
    if (scrollControllerHashtag.hasClients) {
      scrollControllerHashtag.animateTo(
        scrollControllerHashtag.offset + 100, // Adjust as needed
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
  Future<void> getOuApi() async {
    try {

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isOuLoading.value = false;
      } else {
        final response = await ExecutionsService.getOuService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getOuApi json:--> $json");
          if (json['status'] == 'success') {
            ouModel.value = OuModel.fromJson(json);
            if (ouModel.value.data == null || (ouModel.value.data?.isEmpty ?? true)) {
              selectedIndexOu.value = 0;
              await getHashTagApi(ouModel.value.data?[0].id ?? 0);
            } else {
              selectedIndexOu.value = ouModel.value.data?[0].id ?? 0;
              await getHashTagApi(ouModel.value.data?[0].id ?? 0);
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
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isOuLoading.value = false;

      log("getOuApi e:- $e st:- $st");
    } finally {
      isOuLoading.value = false;
    }
  }

  Future<void> getHashTagApi(int? selectedIndexOfOu) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isHashTagLoading.value = false;
      } else {
        final response = await ExecutionsService.getHashTagService(selectedIndexOfOu ?? 1);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getHashTagApi json:--> $json");
          if (json['status'] == 'success') {
            hashtagModel.value = HashtagModel.fromJson(json);

            // if (hashtagModel.value.data == null || (hashtagModel.value.data?.isEmpty ?? true)) {
            //   selectedHashtagIndexOu.value = 0;
            getGalleryApi(
                selectedIndexOfOu: selectedIndexOfOu ?? 1, selectedHashtag: selectedHashtagIndexOu.value, page: 1,selectedHashtagDays: selectedHashtagIndexDaysOu.value);
            // } else {
            //   selectedHashtagIndexOu.value = hashtagModel.value.data?[0].id ?? 0;
            //   getGalleryApi(selectedIndexOfOu:selectedIndexOfOu??1,selectedHashtag: selectedHashtagIndexOu.value??0,page: 1 );
            //
            // }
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
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isHashTagLoading.value = false;

      log("getHashTagApi e:- $e st:- $st");
    } finally {
      isHashTagLoading.value = false;
    }
  }

  Future<void> getGalleryApi(
      {bool? loading,
      int? selectedIndexOfOu,
      int? selectedHashtag,
        int? selectedHashtagDays,
      String? query,
      required int page,
      String? type}) async {
    try {
      isGalleryLoading.value = true;

      if (page == 1) {
        galleryModel.value = data.GalleryModel(data: data.Data(data: <data.GalleryList>[]));
        galleryHasMoreData.value = true;
        isGalleryOnceLoading.value=true;
      }

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();

        isGalleryLoading.value = false;
        isGalleryOnceLoading.value=false;
        return;
      }

      if (!galleryHasMoreData.value) {
        // AppSnackBar.showSnackBar(
        //   title: 'No more comments available',
        //   backgroundColor: AppColors.red,
        //   message: 'You have reached the last page.',
        // );
        isGalleryLoading.value = false;
        return;
      }
      final response = await ExecutionsService.getGalleryService(
          ou: selectedIndexOfOu ?? 1, hashtag: selectedHashtag, query: query ?? '', page: page, type: type ?? '',hashtagDays:selectedHashtagDays);

      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        log("getGalleryApi json:--> $json");

        if (json['status'] == 'success') {
          var newComments = data.GalleryModel.fromJson(json).data;
          isGalleryOnceLoading.value=false;
          if (newComments?.data != null && newComments!.data!.isNotEmpty) {
            galleryModel.update((model) {
              model?.data?.data?.addAll(newComments.data!);
            });

            if (newComments.nextPageUrl == null || newComments.currentPage == newComments.lastPage) {
              galleryHasMoreData.value = false;
              if (((newComments.total ?? 0) < 10)) {
              } else {
                // AppSnackBar.showSnackBar(
                //   title: 'No more data available',
                //   backgroundColor: AppColors.red,
                //   message: 'You have reached the last page.',
                // );
              }
            } else {
              galleryCurrentPage.value = newComments.currentPage! + 1;
            }
          } else {
            galleryHasMoreData.value = false;
            // AppSnackBar.showSnackBar(
            //   title: 'No data found',
            //   backgroundColor: AppColors.red,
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
      isGalleryLoading.value = false;
      log("getGalleryApi e:- $e st:- $st");
    } finally {
      isGalleryLoading.value = false;
    }
  }
}
