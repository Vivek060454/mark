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
import 'package:mark_app/module/authentication/service/register_service.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

import '../../../helper/logout_helper.dart';
import '../../../model/country_model.dart';
import '../../../model/ou_liast_model.dart';

class RegisterControllerController extends GetxController {
  var isGreyOnTop = false.obs;

  TextEditingController firstName = TextEditingController();
  TextEditingController lastName = TextEditingController();
  RxInt isEmailValid = 0.obs;
  TextEditingController registerIdEmail = TextEditingController();
  TextEditingController registerIdPhone = TextEditingController();
  TextEditingController otpCon = TextEditingController();
  RxBool isOuLoading = false.obs;
  RxBool isORegisterLoading = false.obs;
  RxBool hasError = false.obs;
  RxBool getOtPFlag = false.obs;
  RxBool verifiedFlag = false.obs;
  RxBool isCountryLoading = false.obs;
  RxnString selectedOU = RxnString();
  RxnString selectedCountry = RxnString();
  RxInt ouId=0.obs;
  RxInt roleId=2.obs;
  RxInt countryId=0.obs;
  RxBool isOTPFilled = false.obs;
  RxString ISOCode = 'IN'.obs;
  RxString dialCode = '+91'.obs;
  RxInt isPhoneValid = 0.obs;

  Rx<OuLlistModel> ouModel = OuLlistModel().obs;
  Rx<CountryModel> countryModel = CountryModel().obs;


  RxBool isOtpLoading = false.obs;
  RxBool isVerifyOtpLoading = false.obs;
  RxBool hasOtpError = false.obs;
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
  Future<void> getOuApi() async {
    try {
      isOuLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isOuLoading.value = false;
      } else {
        final response = await RegisterService.getOuService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getOuApi json:--> $json");
          if (json['status'] == 'success') {
            ouModel.value = OuLlistModel.fromJson(json);
            if (ouModel.value.ouData != null && ouModel.value.ouData!.isNotEmpty) {

            } else {

            }
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
               Get.back();
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
          Get.back();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          }
          Get.back();
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
          Get.back();
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
          Get.back();
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: AppString().errorWord,
        message: e.toString(),
      );
      isOuLoading.value = false;
      Get.back();
      log("getOuApi e:- $e st:- $st");
    } finally {
      isOuLoading.value = false;
    }
  }


  Future<void> validatePhoneNumber() async {
    try {
      String phoneText = registerIdPhone.text;

      String trimmedPhone = phoneText.startsWith('0') ? phoneText.substring(1) : phoneText;
      final parsedPhone = PhoneNumber.parse(trimmedPhone,
          callerCountry: IsoCode.values.firstWhere(
                (iso) => iso.name == ISOCode.value,
            orElse: () => IsoCode.IN,
          ));

      log('///${isPhoneValid.value}');
      isPhoneValid.value = parsedPhone.isValid() == true ? 2 : 1;
    } catch (e) {
      log('//1/${isPhoneValid.value}');

      isPhoneValid.value = 1;
    }
  }

  Future<void> geCountryApi(int id) async {
    try {
      isCountryLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isCountryLoading.value = false;
      } else {
        final response = await RegisterService.getCountryService(id);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("geCountryApi json:--> $json");
          if (json['status'] == 'success') {
            countryModel.value = CountryModel.fromJson(json);
            if (countryModel.value.ouData != null && countryModel.value.ouData!.isNotEmpty) {

            } else {

            }
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
            Get.back();
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
          Get.back();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          }
          Get.back();
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
          Get.back();
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
          Get.back();
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: AppString().errorWord,
        message: e.toString(),
      );
      isCountryLoading.value = false;
      Get.back();
      log("geCountryApi e:- $e st:- $st");
    } finally {
      isCountryLoading.value = false;
    }
  }


  Future<void> getOtpController({
    required String emailId,

  }) async {
    try {
      isOtpLoading.value = true;
      Get.closeAllSnackbars();
      await Future.delayed(const Duration(milliseconds: 100));
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isOtpLoading.value = false;
        hasError.value = true;
      } else {
        final response =
        await RegisterService.getOtpService( emailId);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));

          log("getOtpController json:--> $json");
          if (json['status'] == 'success') {
            isOtpLoading.value=false;
            getOtPFlag.value=true;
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
            isOtpLoading.value=false;
            hasError.value = true;
            AppSnackBar.showSnackBar(
              title: json["title"] ?? AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          isOtpLoading.value=false;
          hasError.value = true;
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          isOtpLoading.value=false;

          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
        else if (response.statusCode == 429) {
          // hasError.value = true;
        }else {
          hasError.value = true;
          isOtpLoading.value=false;

          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      isOtpLoading.value=false;
      hasError.value = true;

      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isOtpLoading.value = false;
      log("getOtpController e:- $e st:- $st");
    } finally {
      isOtpLoading.value = false;
    }
  }


  Future<void> getVerifyController({
    required String emailId,
    required String otp,

  }) async {
    try {
      isVerifyOtpLoading.value = true;
      Get.closeAllSnackbars();
      await Future.delayed(const Duration(milliseconds: 100));
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isVerifyOtpLoading.value = false;

      } else {
        final response =
        await RegisterService.verifyOtpService( emailId,otp);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));

          log("getOtpController json:--> $json");
          if (json['status'] == 'success') {

            isVerifyOtpLoading.value=false;
            verifiedFlag.value=true;
            Get.back();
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

            AppSnackBar.showSnackBar(
              title: json["title"] ?? AppString().errorWord,
              message: json["message"],
            );

          }
        } else if (response.statusCode == 500) {
          isVerifyOtpLoading.value=false;
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          isVerifyOtpLoading.value=false;
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
        else if (response.statusCode == 429) {
          // hasError.value = true;
        }else {
          isVerifyOtpLoading.value=false;
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      isVerifyOtpLoading.value=false;

      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isOtpLoading.value = false;
      log("getOtpController e:- $e st:- $st");
    } finally {
      isOtpLoading.value = false;
      stopResendTimer();

    }
  }


  Future<void> registeredController({
    required String firstName,required String lastname, String? phoneCode,String? mobile,required int roleId,required int countryId,required String email

  }) async {
    try {
      isORegisterLoading.value = true;
      Get.closeAllSnackbars();
      await Future.delayed(const Duration(milliseconds: 100));
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isORegisterLoading.value = false;

      } else {
        final response =
        await RegisterService.registeredService(firstName, lastname, phoneCode, mobile, roleId, countryId, email);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));

          log("registeredController json:--> $json");
          if (json['status'] == 'success') {

            isORegisterLoading.value=false;

            clearAll();
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
            );

            Get.toNamed(Routes.registrationSplash);
AppSharedPreference.setAllTabPassed(false);
AppSharedPreference.setAvatarPassed(false);
AppSharedPreference.setLanguagePassed(false);


            // ArgumentModel model = ArgumentModel(
            //   emailOrNot: emailOrNot,
            //   loginId: loginId,
            // );
            // Get.toNamed(Routes.verifyOtpScreen, arguments: model);
          } else {

            AppSnackBar.showSnackBar(
              title: json["title"] ?? AppString().errorWord,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          isORegisterLoading.value=false;
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          isORegisterLoading.value=false;
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
        else if (response.statusCode == 429) {
          // hasError.value = true;
        }else {
          isORegisterLoading.value=false;
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      isORegisterLoading.value=false;

      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isORegisterLoading.value = false;
      log("registeredController e:- $e st:- $st");
    } finally {
      isORegisterLoading.value = false;
    }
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
  clearAll(){
    registerIdEmail.clear();
    registerIdPhone.clear();
    firstName.clear();
    lastName.clear();
    selectedCountry.value='';
    selectedOU.value='';
    roleId.value=0;
    verifiedFlag.value=false;
    getOtPFlag.value=false;
otpCon.clear();
  }
  // Future<void> verifyOtpController({
  //   required String loginId,
  //   required String otp,
  //   required bool emailOrNot,
  //   required String fcmToken,
  //   required String device,
  // }) async {
  //   try {
  //     isLoading.value = true;
  //     hasError.value = false;
  //     if (!await CheckInternetConnection().internetAvailable()) {
  //       AppSnackBar.noInterNetSnackBar();
  //       isLoading.value = false;
  //       // hasError.value = true;
  //     } else {
  //       final response = await AuthenticationService.verifyOtpService(
  //         loginId: loginId,
  //         emailOrNot: emailOrNot,
  //         otp: otp, fcmToken: fcmToken, device:device,
  //       );
  //       if (response.statusCode == 200) {
  //         final json = jsonDecode(utf8.decode(response.bodyBytes));
  //         log("verifyOtpController json:--> $json");
  //         if (json['status'] == 'success') {
  //           // AppSnackBar.showSnackBar(
  //           //   title: 'Success',
  //           //   message: json["message"],
  //           //   backgroundColor: AppColors.successColour,
  //           // );
  //           hasError.value = false;
  //           loginModel.value = LoginModel.fromJson(json);
  //           if (AppSharedPreference.getIdNotToClear != (loginModel.value.user?.id ?? 0).toString()) {
  //             AppSharedPreference.clearRlIdKey();
  //           }
  //           AppSharedPreference.setJwtToken(loginModel.value.accessToken ?? '');
  //           AppSharedPreference.setUserId(loginModel.value.user?.id ?? 0);
  //           if ((loginModel.value.user?.roleId ?? 0) == 2) {
  //             AppSharedPreference.setRlId((loginModel.value.user?.id ?? 0).toString());
  //           }
  //           AppSharedPreference.setRoleId(loginModel.value.user?.roleId ?? 0);
  //           AppSharedPreference.setCountryId(loginModel.value.user?.countryId.toString() ?? '');
  //           AppSharedPreference.setOnlineProfileImage(loginModel.value.user?.profileImage ?? '');
  //           String profileImage = await saveImageLocally(loginModel.value.user?.profileImage ?? '');
  //           try {
  //             AppSharedPreference.setOfflineProfileImage(profileImage);
  //           } catch (e) {}
  //           AppSharedPreference.setOnlineOuImage(loginModel.value.userDetails?.ouImage ?? '');
  //           AppSharedPreference.setAvatarId(loginModel.value.userDetails?.avatarId.toString() == 'null'
  //               ? -1
  //               : (loginModel.value.userDetails?.avatarId ?? 0));
  //           clearLoginCons();
  //           if (AppSharedPreference.getAllTabPassed == true) {
  //             Get.offAllNamed(Routes.welcomeSplashScreen);
  //           } else {
  //             Get.offAllNamed(Routes.progressStepScreen);
  //           }
  //         } else {
  //           // hasError.value = true;
  //           AppSnackBar.showSnackBar(
  //             title: json["title"] ?? AppString().errorWord,
  //             message: json["message"],
  //           );
  //         }
  //       } else if (response.statusCode == 500) {
  //         // hasError.value = true;
  //         AppSnackBar.serverErrorSnackBar();
  //       } else if (response.statusCode == 401 || response.statusCode == 408) {
  //         // hasError.value = true;
  //         final json = jsonDecode(utf8.decode(response.bodyBytes));
  //         AppSnackBar.showSnackBar(
  //           title: AppString().errorWord,
  //           message: json["message"],
  //         );
  //       } else {
  //         // hasError.value = true;
  //         AppSnackBar.showSnackBar(
  //           title: '${AppString().errorStatusCode} ${response.statusCode}',
  //           message: response.body,
  //         );
  //       }
  //     }
  //   } catch (e, st) {
  //     // hasError.value = true;
  //     if (e.toString().contains("Client is already closed")) {
  //       log(" e:- $e st:- $st");
  //     } else {
  //       AppSnackBar.showSnackBar(
  //         title: AppString().errorWord,
  //         message: e.toString(),
  //       );
  //     }
  //     isLoading.value = false;
  //     log("verifyOtpController e:- $e st:- $st");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }


}
