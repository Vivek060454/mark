import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/select_avatar_model.dart';
import 'package:mark_app/module/select_language_and_avatar/service/select_language_and_avatar_service.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';

class SelectLanguageAndAvatarController extends GetxController {
  /// select avatar
  RxBool isAvatarLoading = false.obs;
  Rx<SelectAvatarModel> avatarModel = SelectAvatarModel().obs;
  RxInt selectedAvatarIndex = 0.obs;

  Future<void> selectAvatarApi() async {
    try {
      isAvatarLoading.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isAvatarLoading.value = false;
      } else {
        final response = await SelectLanguageAndAvatarService.selectAvatarService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("selectAvatarApi json:--> $json");
          if (json['status'] == 'success') {
            avatarModel.value = SelectAvatarModel.fromJson(json);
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
      isAvatarLoading.value = false;
      log("selectAvatarApi e:- $e st:- $st");
    } finally {
      isAvatarLoading.value = false;
    }
  }

  /// upload avatar
  RxBool isUploadLoading = false.obs;
  RxInt selectedId = (-1).obs;

  Future<void> setUserAvatarController({
    required String avatarId,
  }) async {
    try {
      isUploadLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isUploadLoading.value = false;
      } else {
        final response = await SelectLanguageAndAvatarService.setUserAvatarService(avatarId: avatarId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("setUserAvatarController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
            await AppSharedPreference.setAllTabPassed(true);
            Get.offAllNamed(Routes.bottomNavigationScreen);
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
      isUploadLoading.value = false;
      log("setUserAvatarController e:- $e st:- $st");
    } finally {
      isUploadLoading.value = false;
    }
  }
}
