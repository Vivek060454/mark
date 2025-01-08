import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/local_db/local_db_helper.dart';
import 'package:mark_app/model/profile_model.dart';
import 'package:mark_app/module/bottom_navigation_bar/bottom_navigation_screen.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/profile/service/profile_service.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';

class ProfileController extends GetxController {
  final BottomNavController _bottomNavController = Get.find();

  /// get profile
  RxBool isProfileLoading = false.obs;

  Rx<ProfileModel> profileModel = ProfileModel().obs;

  Future<void> getUserProfileApi() async {
    try {
      isProfileLoading.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isProfileLoading.value = false;
      } else {
        final response = await ProfileService.getUserProfileService();
        print('response -- ${response.statusCode}');
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getUserProfileApi json:--> $json");
          if (json['status'] == 'success') {
            profileModel.value = ProfileModel.fromJson(json);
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
      isProfileLoading.value = false;

      log("getUserProfileApi e:- $e st:- $st");
    } finally {
      isProfileLoading.value = false;
    }
  }

  /// log out
  RxBool isLogOutLoading = false.obs;

  Future<void> logOutApi() async {
    try {
      isLogOutLoading.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isLogOutLoading.value = false;
      } else {
        final response = await ProfileService.logOutService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("logOutApi json:--> $json");
          if (json['status'] == 'success') {
            await DatabaseHelper.instance.deleteOutletDatabase();
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
            AppSharedPreference.clear();
            Get.offAllNamed(Routes.login);
            selectedTab.value = 0;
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
      isLogOutLoading.value = false;

      log("logOutApi e:- $e st:- $st");
    } finally {
      isProfileLoading.value = false;
    }
  }
}
