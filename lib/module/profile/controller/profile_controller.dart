import 'dart:convert';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/save_offline_image.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/local_db/local_db_helper.dart';
import 'package:mark_app/model/profile_model.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/profile/service/profile_service.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';

import '../../../helper/sql_post_data_helper.dart';
import '../../../model/privacy_model.dart';

class ProfileController extends GetxController {
  final BottomNavController _bottomNavController = Get.find();
  ///
  TextEditingController nameCon = TextEditingController();
  TextEditingController numberCon = TextEditingController();
  TextEditingController emailCon = TextEditingController();
  /// get profile
  RxBool isProfileLoading = false.obs;
  // RxBool isTermsAtBottom = false.obs;
  RxBool isPrivacyAtBottom = false.obs;
  Rx<String> policy = ''.obs;
  Rx<String> policyName = ''.obs;
  Rx<PrivacyModel> privacyModel = PrivacyModel().obs;
  Rx<ProfileModel> profileModel = ProfileModel().obs;

  Future<void> getUserProfileApi(
      {bool? saveProfileImage, bool? saveOuImage, bool? updateOtherData, bool? navigationOffAllHome}) async {
    try {
      isProfileLoading.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isProfileLoading.value = false;
      } else {
        final response = await ProfileService.getUserProfileService();
        log('response -- ${response.statusCode}');
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getUserProfileApi json:--> $json  ");
          if (json['status'] == 'success') {
            profileModel.value = ProfileModel.fromJson(json);
            if (updateOtherData == true) {
              AppSharedPreference.setIdNotToClear(profileModel.value.user?.id.toString() ?? '');
              AppSharedPreference.setOuShortName(profileModel.value.user?.acronynms ?? '');
              AppSharedPreference.setOuLongName(profileModel.value.user?.ouName ?? '');
              AppSharedPreference.setOuColorCode(profileModel.value.user?.ouColorCode ?? '');
              AppSharedPreference.setOnlineOuImage(profileModel.value.user?.ouImage ?? '');
              AppSharedPreference.setOnlineProfileImage(profileModel.value.user?.profileImage ?? '');
              AppSharedPreference.setLanguageCode(profileModel.value.user?.language ?? '');
              AppSharedPreference.setLanguageName(profileModel.value.user?.languageName ?? '');
              AppSharedPreference.setMobileNumber(profileModel.value.user?.mobileNo ?? '');
              AppSharedPreference.setEmail(profileModel.value.user?.email ?? '');
              AppSharedPreference.setAvatarId(profileModel.value.user?.avatarId ?? -1);
              AppSharedPreference.setUserName(profileModel.value.user?.name ?? '');
              AppSharedPreference.setPhoneCode(profileModel.value.user?.phoneCode ?? '');
              AppSharedPreference.setAllPost(profileModel.value.user?.allowPost ?? 0);
              AppSharedPreference.setOuChangeAccess(profileModel.value.user?.allowOuChange ?? 0);




              AppSharedPreference.setAllTabPassed(true);
              AppSharedPreference.setLanguagePassed(true);
              AppSharedPreference.setAvatarPassed(true);


            }
            try {
              if (saveProfileImage == true) {
                AppSharedPreference.setOnlineProfileImage(profileModel.value.user?.profileImage ?? '');
                String profileImagePath = await saveImageLocally(profileModel.value.user?.profileImage ?? '');

                if (profileImagePath.isNotEmpty) {
                  AppSharedPreference.setOfflineProfileImage(profileImagePath);
                }
              }
              if (saveOuImage == true) {
                String ouImagePath = await saveImageLocally(profileModel.value.user?.ouImage ?? '');
                if (ouImagePath.isNotEmpty) {
                  AppSharedPreference.setOfflineOuImage(ouImagePath);
                }
              }
            } catch (e) {}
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
        }
        else if (response.statusCode == 429) {
          log('erorr/////${response.statusCode}');
        }
        else {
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
      isProfileLoading.value = false;

      log("getUserProfileApi e:- $e st:- $st");
    } finally {
      isProfileLoading.value = false;
      log('finally block called ===');
      if (navigationOffAllHome == true) {
        await Future.delayed(const Duration(seconds: 2));
        Get.offAllNamed(Routes.bottomNavigationScreen);
      }
    }
  }

  /// log out
  RxBool isLogOutLoading = false.obs;
  RxBool privacyLoading = false.obs;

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
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.successColour,
            // );
            // AppSharedPreference.clear();
            await AppSharedPreference.clearAllExceptRlId().then((_) => Get.offAllNamed(Routes.login));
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
        }
        else if (response.statusCode == 429) {
          log('erorr/////${response.statusCode}');
        }
        else {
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
      isLogOutLoading.value = false;

      log("logOutApi e:- $e st:- $st");
    } finally {
      isLogOutLoading.value = false;
    }
  }

  Future<String?> getFCMToken() async {
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      String? token = await messaging.getToken();
    } catch (e) {
      log("Error getting FCM token: $e");
      return null;
    }
  }

  Future<void> privacyApi() async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        // If there's no internet, fetch from local database
        String? storedPrivacyPolicy = await DatabaseHelperV2().getPrivacyPolicy();
        if (storedPrivacyPolicy != null) {
          // Parse and set the stored data
          privacyModel.value = PrivacyModel.fromJson(json.decode(storedPrivacyPolicy));
        } else {
          // Handle case where there's no data saved in the database
          AppSnackBar.noInterNetSnackBar();
        }
        privacyLoading.value = false;
      } else {
        final response = await ProfileService.policyService();
        if (response.statusCode == 200) {
          if (response.statusCode == 200) {
            final json = jsonDecode(utf8.decode(response.bodyBytes));
            log("privacyApi json:--> $json");
            if (json['status'] == 'success') {
              privacyModel.value = PrivacyModel.fromJson(json);

              await DatabaseHelperV2().clearPrivacyPolicy();
              await DatabaseHelperV2().savePrivacyPolicy(jsonEncode(json));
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
          }
          else if (response.statusCode == 429) {
            log('erorr/////${response.statusCode}');
          }
          else {
            AppSnackBar.showSnackBar(
              title: '${AppString().errorStatusCode} ${response.statusCode}',
              message: response.body,
            );
          }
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
      privacyLoading.value = false;

      log("privacyApi e:- $e st:- $st");
    } finally {
      privacyLoading.value = false;
    }
  }
}
