import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/profile_model.dart';
import 'package:mark_app/module/profile/service/profile_service.dart';
import 'package:mark_app/utils/app_colors.dart';

class ProfileController extends GetxController {
  /// get profile
  RxBool isProfileLoading = false.obs;
  RxInt isProfileApiCalled = 0.obs;

  Rx<ProfileModel> profileModel = ProfileModel().obs;

  Future<void> getUserProfileApi({bool? loading}) async {
    try {
      if (loading ?? false) {
        isProfileLoading.value = true;
      }
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isProfileLoading.value = false;
      } else {
        final response = await ProfileService.getUserProfileService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getUserProfileApi json:--> $json");
          if (json['status'] == 'success') {
            profileModel.value = ProfileModel.fromJson(json);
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
      isProfileLoading.value = false;

      log("getUserProfileApi e:- $e st:- $st");
    } finally {
      isProfileApiCalled.value = 1;
      isProfileLoading.value = false;
    }
  }
}
