import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/save_offline_image.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/id_name_model.dart';
import 'package:mark_app/model/select_avatar_model.dart';
import 'package:mark_app/model/show_language_model.dart';
import 'package:mark_app/model/updated_profile_model.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/module/select_language_and_avatar/service/select_language_and_avatar_service.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';

class SelectLanguageAndAvatarController extends GetxController {
  RxBool isLoading = false.obs;


  RxString selectedLanguage=''.obs;
  ImagePicker pick = ImagePicker();
  RxString imagePath = ''.obs;

  Future<void> pickProfileImage(ImageSource source, {bool? callApi}) async {
    XFile? image = await pick.pickImage(source: source);

    if (image != null) {
      selectedId.value = -1;
      selectedAvatarIndex.value = -1;
      image = image;
      imagePath.value = image.path;

      if (callApi ?? true) {
        await setUserProfileController(imagePath: imagePath.value,fromWhere: 'profile' );
      }
    }
  }

  /// get language
  Rx<ShowLanguageModel> showLanguageModel = ShowLanguageModel().obs;
  RxString selectLanguage = ''.obs;
  RxString selectLanguageCode = ''.obs;
  RxList<IdNamePair> languageList = <IdNamePair>[].obs;
  RxString updatedProfile = ''.obs;

  Future<void> getLanguageApi() async {
    try {
      isLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isLoading.value = false;
      } else {
        final response = await SelectLanguageAndAvatarService.selectLanguageService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getLanguageApi json:--> $json");
          if (json['status'] == 'success') {
            showLanguageModel.value = ShowLanguageModel.fromJson(json);
            languageList.clear();
            if ((showLanguageModel.value.data ?? []).isNotEmpty) {
              languageList.value = (showLanguageModel.value.data ?? []).map((e) {
                return IdNamePair(
                  id: e.id ?? 0,
                  name: e.name ?? '',
                  slung: e.code ?? '',
                );
              }).toList();
            }
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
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
            title: 'Error Status Code ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
      );
      isLoading.value = false;
      log("getLanguageApi e:- $e st:- $st");
    } finally {
      isLoading.value = false;
    }
  }

  /// change language slung
  Future<void> changeLanguageController({
    required String languageSlung,
  }) async {
    try {
      print('languageSlung -- $languageSlung');
      isUploadLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isUploadLoading.value = false;
      } else {
        final response = await SelectLanguageAndAvatarService.changeUserLanguageService(languageSlung: languageSlung);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("changeLanguageController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.successColour,
            );
            await AppSharedPreference.setLanguagePassed(true);
            // await AppSharedPreference.setLanguageCode('hi');
            // await AppSharedPreference.setLanguageName('hindi');

            Get.toNamed(Routes.selectAvatarScreen, arguments: 'onboard');
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            message: json["message"],
          );
        }
        else if (response.statusCode == 429) {
          log('erorr/////${response.statusCode}');
        }
        else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
      );
      isUploadLoading.value = false;
      log("changeLanguageController e:- $e st:- $st");
    } finally {
      isUploadLoading.value = false;
    }
  }

  /// select avatar
  Rx<SelectAvatarModel> avatarModel = SelectAvatarModel().obs;
  Rx<UpdatedProfileModel> updateProfileModel = UpdatedProfileModel().obs;
  RxInt selectedAvatarIndex = 0.obs;

  Future<void> selectAvatarApi() async {
    try {
      isLoading.value = true;
      selectedAvatarIndex.value = 0;
      selectedId.value = -1;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isLoading.value = false;
      } else {
        final response = await SelectLanguageAndAvatarService.selectAvatarService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("selectAvatarApi json:--> $json");
          if (json['status'] == 'success') {
            avatarModel.value = SelectAvatarModel.fromJson(json);
            if ((avatarModel.value.data ?? []).isNotEmpty) {
              if (AppSharedPreference.getAvatarId != -1) {
                int? index =
                    (avatarModel.value.data ?? []).indexWhere((test) => test.id == AppSharedPreference.getAvatarId);
                if (index != -1) {
                  selectedId.value = avatarModel.value.data?[index].id ?? 0;
                  selectedAvatarIndex.value = index;
                }
              } else {
                selectedId.value = -1;
                imagePath.value = AppSharedPreference.getOfflineProfileImage ?? '';
              }
            }
          } else {

            AppSnackBar.showSnackBar(
              title: 'Error',
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          }
        }
        else if (response.statusCode == 429) {
          log('erorr${response.statusCode}');
        }else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
      );
      isLoading.value = false;
      log("selectAvatarApi e:- $e st:- $st");
    } finally {
      isLoading.value = false;
    }
  }

  /// upload avatar
  RxBool isUploadLoading = false.obs;
  RxInt selectedId = (-1).obs;

  Future<void> setUserAvatarController({
    required String avatarId,
    required String fromWhere,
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
              backgroundColor: AppColors.successColour,
            );

            await AppSharedPreference.setAvatarId(int.parse(avatarId));
            await AppSharedPreference.setAvatarPassed(true);
            AppSharedPreference.setOnlineProfileImage(avatarModel.value.data?[selectedAvatarIndex.value].image ?? '');
            try {
              String profileImagePath =
                  await saveImageLocally(avatarModel.value.data?[selectedAvatarIndex.value].image ?? '');

              if (profileImagePath.isNotEmpty) {
                AppSharedPreference.setOfflineProfileImage(profileImagePath);
              }
            } catch (e) {
              print(e);
            }
            if (fromWhere == 'profile') {
              Navigator.pop(Get.context!);
              Get.forceAppUpdate();
            } else {
              Get.offAllNamed(Routes.welcomeSplashScreen);
            }
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            message: json["message"],
          );
        }

        else if (response.statusCode == 429) {
          log('erorr${response.statusCode}');
        }
        else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
      );
      isUploadLoading.value = false;
      log("setUserAvatarController e:- $e st:- $st");
    } finally {
      isUploadLoading.value = false;
    }
  }

  Future<void> setUserProfileController({String? imagePath, String? fromWhere}) async {
    try {
      isUploadLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isUploadLoading.value = false;
      } else {
        MitController mitController = Get.find();

        File? compressed1File = await mitController.testCompressAndGetFile(File(imagePath ?? ''),
            '${mitController.directoryPath.value}/${DateTime.now().millisecondsSinceEpoch}.${(imagePath ?? '').split('.').last}');

        final response = await SelectLanguageAndAvatarService.setUserProfileService(image: compressed1File);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("setUserAvatarController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.successColour,
            );

            await AppSharedPreference.setOnlineProfileImage(updateProfileModel.value.profileImage ?? '');
            updatedProfile.value = AppSharedPreference.getOnlineProfileImage ?? '';
            try {
              String profileImagePath = await saveImageLocally(updateProfileModel.value.profileImage ?? '');

              if (profileImagePath.isNotEmpty) {
                AppSharedPreference.setOfflineProfileImage(profileImagePath);
              }
            } catch (e) {
              print(e);
            }
            if (fromWhere == 'profile') {
              ProfileController controller = Get.find();
              // Navigator.pop(Get.context!);
             await controller.getUserProfileApi(saveProfileImage: true,);
              Get.forceAppUpdate();
            } else {
              Get.offAllNamed(Routes.welcomeSplashScreen);
            }
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            message: json["message"],
          );
        }

        else if (response.statusCode == 429) {
          log('erorr${response.statusCode}');
        }
        else {
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
      );
      isUploadLoading.value = false;
      log("setUserAvatarController e:- $e st:- $st");
    } finally {
      isUploadLoading.value = false;
    }
  }
}
