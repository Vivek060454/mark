import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/save_offline_image.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/login_model.dart';
import 'package:mark_app/module/authentication/service/auth_service.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';

class AuthController extends GetxController {
  TextEditingController loginIdEmail = TextEditingController();
  TextEditingController loginIdPhone = TextEditingController();
  TextEditingController otpCon = TextEditingController();
  RxString fcmToken = ''.obs;
  RxString deviceId = ''.obs;

  RxBool isLoading = false.obs;
  RxBool hasError = false.obs;

  RxBool isOTPFilled = false.obs;
  RxString ISOCode = 'IN'.obs;
  RxString dialCode = '+91'.obs;
  RxInt isPhoneValid = 0.obs;

  RxBool termsAgree = true.obs;
  RxBool privacyAgree = true.obs;
  RxBool whatsapp = false.obs;
  Rx<LoginModel> loginModel = LoginModel().obs;
  RxInt tabIndex = 1.obs;
  RxInt isEmailValid = 0.obs;
  RxInt resendTimer = 90.obs;
  Timer? _timer;

  void startResendTimer() {
    resendTimer.value = 90;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendTimer.value > 0) {
        resendTimer.value--;
        print("Timer Updated: ${resendTimer.value}"); // Debugging
        resendTimer.refresh();
      } else {
        timer.cancel();
      }
    });
  }

  void stopResendTimer() {
    _timer?.cancel();
    resendTimer.value = 0;
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void isValidEmail(String value) {
    if (value.length > 5) {
      final emailRegex =
          RegExp(r'^[a-zA-Z0-9]+([._%+-][a-zA-Z0-9]+)*@[a-zA-Z0-9]+([._%+-][a-zA-Z0-9]+)*\.[a-zA-Z]{2,}$');
      isEmailValid.value = emailRegex.hasMatch(value) == true ? 2 : 1;
    } else {
      isEmailValid.value = 0;
    }
  }

  clearLoginCons() {
    loginIdEmail.clear();
    loginIdPhone.clear();
    otpCon.clear();
  }

  Future<void> getOtpController({
    required String loginId,
    required bool emailOrNot,
    required bool whatsappFlag,
    required String phoneCode,
  }) async {
    try {
      isLoading.value = true;
      Get.closeAllSnackbars();
      await Future.delayed(const Duration(milliseconds: 100));
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isLoading.value = false;
        hasError.value = true;
      } else {
        final response = await AuthenticationService.getOtpService(
            loginId: loginId, emailOrNot: emailOrNot, phoneCode: phoneCode, whatsappFlag: whatsappFlag);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getOtpController json:--> $json");
          if (json['status'] == 'success') {
            hasError.value = false;
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.success,
            // );
            // ArgumentModel model = ArgumentModel(
            //   emailOrNot: emailOrNot,
            //   loginId: loginId,
            // );
            // Get.toNamed(Routes.verifyOtpScreen, arguments: model);
          } else {
            stopResendTimer();
            hasError.value = true;
            AppSnackBar.showSnackBar(
              title: json["title"] ?? AppString().errorWord,
              message: json["message"],
            );
            handleResponse(json, loginId);
          }
        } else if (response.statusCode == 500) {
          stopResendTimer();
          hasError.value = true;
          AppSnackBar.serverErrorSnackBar();
        }else if (response.statusCode == 429) {
          // hasError.value = true;
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          hasError.value = true;
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
          stopResendTimer();
        } else {
          hasError.value = true;
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
          stopResendTimer();
        }
      }
    } catch (e, st) {
      hasError.value = true;

      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
        stopResendTimer();
      }
      isLoading.value = false;
      log("getOtpController e:- $e st:- $st");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> handleResponse(Map<String, dynamic> jsonResponse, String userEmail) async {
    if (jsonResponse["not_registered"] == 1) {
      // if (userEmail.contains("coca-cola.com")) {
      await Future.delayed(Duration(milliseconds: 500), (() {
        Get.toNamed(Routes.registeredScreen);
      }));
      // } else {
      //   print("Email does not match, no navigation.");
      // }
    } else {
      print("Message is not 1, no navigation.");
    }
  }

  Future<void> verifyOtpController({
    required String loginId,
    required String otp,
    required bool emailOrNot,
    required String fcmToken,
    required String device,
  }) async {
    try {
      isLoading.value = true;
      hasError.value = false;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isLoading.value = false;
        // hasError.value = true;
      } else {
        final response = await AuthenticationService.verifyOtpService(
          loginId: loginId,
          emailOrNot: emailOrNot,
          otp: otp,
          fcmToken: fcmToken,
          device: device,
        );
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("verifyOtpController json:--> $json");
          if (json['status'] == 'success') {
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.successColour,
            // );
            stopResendTimer();

            hasError.value = false;
            loginModel.value = LoginModel.fromJson(json);
            if (AppSharedPreference.getIdNotToClear != (loginModel.value.user?.id ?? 0).toString()) {
              AppSharedPreference.clearRlIdKey();
            }
            AppSharedPreference.setJwtToken(loginModel.value.accessToken ?? '');
            AppSharedPreference.setUserId(loginModel.value.user?.id ?? 0);
            if ((loginModel.value.user?.roleId ?? 0) == 2) {
              AppSharedPreference.setRlId((loginModel.value.user?.id ?? 0).toString());
            }
            AppSharedPreference.setRoleId(loginModel.value.user?.roleId ?? 0);
            AppSharedPreference.setCountryId(loginModel.value.user?.countryId.toString() ?? '');
            AppSharedPreference.setOnlineProfileImage(loginModel.value.user?.profileImage ?? '');
            AppSharedPreference.setAllTabPassed((loginModel.value.user?.isOnboarding ?? 1) == 1 ? true : false);
            AppSharedPreference.setAvatarPassed((loginModel.value.user?.isOnboarding ?? 1) == 1 ? true : false);
            AppSharedPreference.setLanguagePassed((loginModel.value.user?.isOnboarding ?? 1) == 1 ? true : false);
            if ((loginModel.value.user?.profileImage ?? '').isNotEmpty) {
              String profileImage = await saveImageLocally(loginModel.value.user?.profileImage ?? '');

              try {
                AppSharedPreference.setOfflineProfileImage(profileImage);
              } catch (e) {}
            }
            AppSharedPreference.setOnlineOuImage(loginModel.value.userDetails?.ouImage ?? '');
            AppSharedPreference.setAvatarId(loginModel.value.userDetails?.avatarId.toString() == 'null'
                ? -1
                : (loginModel.value.userDetails?.avatarId ?? 0));
            clearLoginCons();
            if (AppSharedPreference.getAllTabPassed == true) {
              AppSharedPreference.setAvatarPassed(true);
              AppSharedPreference.setLanguagePassed(true);
              Get.offAllNamed(Routes.welcomeSplashScreen);
            } else {
              Get.offAllNamed(Routes.progressStepScreen);
            }
          } else {
            // hasError.value = true;
            AppSnackBar.showSnackBar(
              title: json["title"] ?? AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          // hasError.value = true;
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 429) {
          // hasError.value = true;
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          // hasError.value = true;
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else {
          // hasError.value = true;
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      // hasError.value = true;
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isLoading.value = false;
      log("verifyOtpController e:- $e st:- $st");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getFCMToken() async {
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      NotificationSettings settings = await messaging.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        log('Notification permission denied');
        return;
      }

      String? token = await messaging.getToken();
      if (token != null && token.isNotEmpty) {
        fcmToken.value = token;
        log('FCM Token: $token');
      } else {
        log('Failed to retrieve FCM token');
      }

      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
        fcmToken.value = newToken;
        print('FCM Token refreshed: $newToken');
      }).onError((error) {
        print('FCM Token refresh error: $error');
      });
    } catch (e, stackTrace) {
      print('Error fetching FCM token: $e');
      print(stackTrace);
    }
  }

  Future<void> fetchDeviceInfo() async {
    try {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        deviceId.value = androidInfo.id;
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        deviceId.value = iosInfo.identifierForVendor ?? ""; // Unique iOS ID
      }

      log("✅ Device ID: $deviceId");
    } catch (e, stackTrace) {
      log("❌ Error fetching device info: $e", stackTrace: stackTrace);
    }
  }
}
