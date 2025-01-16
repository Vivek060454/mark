import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/argument_helper_model.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/login_model.dart';
import 'package:mark_app/module/authentication/service/auth_service.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';

class AuthController extends GetxController {
  TextEditingController loginId = TextEditingController();
  TextEditingController otpCon = TextEditingController();

  RxBool isLoading = false.obs;
  RxBool isOTPFilled = false.obs;
  RxBool termsAgree = true.obs;
  RxBool privacyAgree = true.obs;
  Rx<LoginModel> loginModel = LoginModel().obs;
  RxInt tabIndex = 0.obs;

  Future<void> getOtpController({
    required String loginId,
    required bool emailOrNot,
  }) async {
    try {
      isLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isLoading.value = false;
      } else {
        final response = await AuthenticationService.getOtpService(
          loginId: loginId,
          emailOrNot: emailOrNot,
        );
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getOtpController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
            ArgumentModel model = ArgumentModel(
              emailOrNot: emailOrNot,
              loginId: loginId,
            );
            Get.toNamed(Routes.verifyOtpScreen, arguments: model);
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
      isLoading.value = false;
      log("getOtpController e:- $e st:- $st");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtpController({
    required String loginId,
    required String otp,
    required bool emailOrNot,
  }) async {
    try {
      isLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isLoading.value = false;
      } else {
        final response = await AuthenticationService.verifyOtpService(
          loginId: loginId,
          emailOrNot: emailOrNot,
          otp: otp,
        );
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("verifyOtpController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
            loginModel.value = LoginModel.fromJson(json);
            AppSharedPreference.setJwtToken(loginModel.value.accessToken ?? '');
            AppSharedPreference.setUserId(loginModel.value.user?.id ?? 0);
            AppSharedPreference.setRoleId(loginModel.value.user?.roleId ?? 0);
            AppSharedPreference.setCountryId(loginModel.value.user?.countryId.toString() ?? '');
            AppSharedPreference.setUserName(loginModel.value.user?.name ?? '');
            Get.offAllNamed(Routes.selectAvatarScreen);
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
      isLoading.value = false;
      log("verifyOtpController e:- $e st:- $st");
    } finally {
      isLoading.value = false;
    }
  }
}
