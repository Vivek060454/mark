import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/model/channel_milestones_model.dart';
import 'package:mark_app/model/id_name_model.dart';
import 'package:mark_app/local_db/local_db_helper.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/channel_data_model.dart';
import 'package:mark_app/model/order_history_model.dart';
import 'package:mark_app/model/outlet_model.dart';
import 'package:mark_app/model/team_member_model.dart';
import 'package:mark_app/module/mit/screen/congratulations_screen.dart';
import 'package:mark_app/module/mit/service/mit_service.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:path_provider/path_provider.dart';

class MitController extends GetxController {
  TextEditingController outletNameCon = TextEditingController();
  RxList<RxList<String>> argDataList = <RxList<String>>[].obs;
  RxList<RxString> answerList = <RxString>[RxString('')].obs;
  RxString imageSelected = ''.obs;
  RxInt channelIndex = (-1).obs;
  RxBool isConnectWithRlLoading = false.obs;
  RxBool roleId = false.obs;
  RxBool hasSubmittedData = false.obs; // Tracks submission status
  Rx<DateTime> lastSubmissionDate = DateTime.now().obs; // Tracks last submission date

  getRole() {
    roleId.value = AppSharedPreference.getRoleId == 2 ? true : false;
  }

  clearCons() {
    imageSelected.value = '';
    selectChannel.value = '';
    selectChannelId.value = '';
    channelIndex.value = (-1);
    argDataList.clear();
    answerList.clear();
    outletNameCon.clear();
  }

  /// select channel
  RxString selectChannel = ''.obs;
  RxString selectChannelId = ''.obs;
  RxList<IdNamePair> channelList = <IdNamePair>[].obs;

  storeSearchableData() {
    channelList.clear();
    if ((channelDataModel.value.data ?? []).isNotEmpty) {
      channelList.value = (channelDataModel.value.data ?? []).map((e) {
        return IdNamePair(
          id: e.id ?? 0,
          name: e.name ?? '',
        );
      }).toList();
    }
  }

  /// get profile
  RxBool isChannelLoading = false.obs;
  RxBool errorInApiCall = false.obs;

  Rx<ChannelDataModel> channelDataModel = ChannelDataModel().obs;

  Future<void> getChannelDataApi({bool? loading}) async {
    try {
      // channelDataModel.value = ChannelDataModel();
      // if (loading ?? false) {
      isChannelLoading.value = true;
      errorInApiCall.value = false;
      // }
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isChannelLoading.value = false;
        errorInApiCall.value = true;
        fetchLocalChannelData();
      } else {
        final response = await MitService.getChannelDataService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getChannelDataApi json:--> $json");
          if (json['status'] == 'success') {
            channelDataModel.value = ChannelDataModel.fromJson(json);
            storeSearchableData();
            errorInApiCall.value = false;
            isChannelLoading.value = false;

            await DatabaseHelper.instance.insertJsonData(json);
          } else {
            errorInApiCall.value = true;
            fetchLocalChannelData();
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          errorInApiCall.value = true;
          fetchLocalChannelData();
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          errorInApiCall.value = true;
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          } else {
            fetchLocalChannelData();
          }
        } else {
          errorInApiCall.value = true;
          fetchLocalChannelData();
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      errorInApiCall.value = true;
      fetchLocalChannelData();
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      isChannelLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      isChannelLoading.value = false;
    }
  }

  Future<void> connectWithRlController({
    required int rlID,
    required int userID,
  }) async {
    try {
      isConnectWithRlLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isConnectWithRlLoading.value = true;
      } else {
        final response = await MitService.connectWithRl(rlID: rlID, userID: userID);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("connectWithRlController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              title: 'Success',
              message: json["message"],
              backgroundColor: AppColors.green,
            );
            isConnectWithRlLoading.value = true;
            Get.off(const CongratulationsScreen());
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
            Get.back();
            isConnectWithRlLoading.value = true;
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
      isConnectWithRlLoading.value = true;

      log("writeCommentController e:- $e st:- $st");
    } finally {
      isConnectWithRlLoading.value = true;
    }
  }

  Future<void> fetchLocalChannelData() async {
    try {
      final jsonData = await DatabaseHelper.instance.fetchJsonData();

      if (jsonData != null) {
        log("Fetched data from local storage: $jsonData");

        channelDataModel.value = ChannelDataModel.fromJson(jsonData);
        storeSearchableData();
        log("Fetched data from local storage channelDataModel.value: ${channelDataModel.value.toJson()}");
        // AppSnackBar.showSnackBar(
        //   title: 'Success',
        //   message: 'Channel data loaded from local storage.',
        //   backgroundColor: AppColors.green,
        // );
      } else {
        AppSnackBar.showSnackBar(
          title: 'No Data',
          message: 'No channel data found in local storage.',
          backgroundColor: AppColors.red,
        );
      }
    } catch (e, st) {
      log('Error fetching data from local storage: $e $st');
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
    }
  }

  RxString directoryPath = ''.obs;

  getExternalPath() async {
    if (Platform.isAndroid) {
      var directory = await getExternalStorageDirectory();
      directoryPath.value = directory?.path ?? '';
    } else if (Platform.isIOS) {
      var directory = await getLibraryDirectory();
      directoryPath.value = directory.path;
    }
    update();
  }

  RxBool compressing = false.obs;

  Future<File?> testCompressAndGetFile(File file, String targetPath) async {
    try {
      compressing.value = true;
      var result = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: 70,
      );
      log('result --- ${result} --- ${file.path} --- $targetPath');
      if (result != null) {
        return File(result.path);
      } else {
        return null;
      }
    } catch (e, st) {
      compressing.value = false;
      log("testCompressAndGetFile error--------->$e---------->$st");
    } finally{
      compressing.value = false;
    }
    return null;
  }

  /// offline form data
  var outlets = <Outlet>[].obs;

  Future<void> fetchOutlets() async {
    outlets.clear();
    outlets.value = await DatabaseHelper.instance.fetchOutlets();
    log('outlets.value --- ${outlets.first.toMap()}');
    isSubmitLoading.value = false;
    // if (!await CheckInternetConnection().internetAvailable()) {
    //   isSubmitLoading.value = false;
    //   clearCons();
    // } else {
    //   var filteredData = outlets.where((element) => element.isSynced == false).toList();
    //   if (filteredData.isNotEmpty) {
    //     for (var a in filteredData) {
    //       File? compressed1File = await testCompressAndGetFile(File(a.ml1Img ?? ''),
    //           '${directoryPath.value}/${DateTime.now().millisecondsSinceEpoch}.${a.ml1Img?.split('.').last}');
    //       File? compressed2File = await testCompressAndGetFile(File(a.ml2Img ?? ''),
    //           '${directoryPath.value}/${DateTime.now().millisecondsSinceEpoch}.${a.ml2Img?.split('.').last}');
    //       File? compressed3File = await testCompressAndGetFile(File(a.ml3Img ?? ''),
    //           '${directoryPath.value}/${DateTime.now().millisecondsSinceEpoch}.${a.ml3Img?.split('.').last}');
    //
    //       await submitFormDataApi(
    //         offlineDataId: a.id,
    //         outletName: a.outletName,
    //         channelId: a.channelId,
    //         userId: a.userId,
    //         createdAt: a.createdAt,
    //         milestoneId1: a.ml1Que,
    //         milestoneId2: a.ml2Que,
    //         milestoneId3: a.ml3Que,
    //         milestoneAnswer1: a.ml1Ans,
    //         milestoneAnswer2: a.ml2Ans,
    //         milestoneAnswer3: a.ml3Ans,
    //         isApproved1: a.isApproved1,
    //         isApproved2: a.isApproved2,
    //         isApproved3: a.isApproved3,
    //         milestoneImage1: compressed1File,
    //         milestoneImage2: compressed2File,
    //         milestoneImage3: compressed3File,
    //       );
    //     }
    //   }
    // }
  }

  Future<void> addOutlet(Outlet outlet) async {
    try {
      isSubmitLoading.value = true;
      await DatabaseHelper.instance.insertOutlet(outlet);

      fetchOutlets();
    } catch (e, st) {
      log('addOutlet error --- $e, $st');
      isSubmitLoading.value = false;
    }
  }

  /// submit form
  RxBool isSubmitLoading = false.obs;

  Future<void> submitFormDataApi({
    int? offlineDataId,
    String? outletName,
    String? channelId,
    String? userId,
    String? createdAt,
    String? milestoneId1,
    String? milestoneId2,
    String? milestoneId3,
    String? milestoneAnswer1,
    String? milestoneAnswer2,
    String? milestoneAnswer3,
    String? isApproved1,
    String? isApproved2,
    String? isApproved3,
    File? milestoneImage1,
    File? milestoneImage2,
    File? milestoneImage3,
  }) async {
    try {
      isSubmitLoading.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isSubmitLoading.value = false;
      } else {
        final response = await MitService.submitFormService(
          outletName: outletName,
          channelId: channelId,
          userId: userId,
          createdAt: createdAt,
          milestoneId1: milestoneId1,
          milestoneId2: milestoneId2,
          milestoneId3: milestoneId3,
          milestoneAnswer1: milestoneAnswer1,
          milestoneAnswer2: milestoneAnswer2,
          milestoneAnswer3: milestoneAnswer3,
          isApproved1: isApproved1,
          isApproved2: isApproved2,
          isApproved3: isApproved3,
          milestoneImage1: milestoneImage1,
          milestoneImage2: milestoneImage2,
          milestoneImage3: milestoneImage3,
        );
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("submitFormDataApi json:--> $json");
          if (json['status'] == 'success') {
            isSubmitLoading.value = false;
            AppSnackBar.showSnackBar(
              title: 'Success',
              backgroundColor: AppColors.green,
              message: json["message"],
            );
            await DatabaseHelper.instance.updateOutlet(offlineDataId ?? 0, 1);
            await DatabaseHelper.instance.deleteOutlet(offlineDataId ?? 0);
            hasSubmittedData.value = true;
            lastSubmissionDate.value = DateTime.now(); // Local timezone
            await AppSharedPreference.setLastSubmissionDate(lastSubmissionDate.value.toIso8601String());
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
      isSubmitLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      clearCons();
      isSubmitLoading.value = false;
    }
  }

  Future<void> uploadImageAsPost({
    File? image,
  }) async {
    try {
      isSubmitLoading.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isSubmitLoading.value = false;
      } else {
        final response = await MitService.uploadImageAsPost(image: image);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("uploadImageAsPost json:--> $json");
          if (json['status'] == 'success') {
            isSubmitLoading.value = false;
            AppSnackBar.showSnackBar(
              title: 'Success',
              backgroundColor: AppColors.green,
              message: json["message"],
            );
            // await DatabaseHelper.instance.updateOutlet(offlineDataId ?? 0, 1);
            // await DatabaseHelper.instance.deleteOutlet(offlineDataId ?? 0);
            // hasSubmittedData.value = true;
            // lastSubmissionDate.value = DateTime.now(); // Local timezone
            // await AppSharedPreference.setLastSubmissionDate(
            //     lastSubmissionDate.value.toIso8601String());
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
      isSubmitLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      clearCons();
      isSubmitLoading.value = false;
    }
  }

  Rx<OrderHistoryModel> orderHistoryModel = OrderHistoryModel().obs;

  Future<void> getOrdersHistoryService({bool? loading}) async {
    try {
      // channelDataModel.value = ChannelDataModel();
      // if (loading ?? false) {
      isChannelLoading.value = true;
      errorInApiCall.value = false;
      // }
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isChannelLoading.value = false;
        errorInApiCall.value = true;
        fetchLocalChannelData();
      } else {
        final response = await MitService.getOrdersHistoryService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getChannelDataApi json:--> $json");
          if (json['status'] == 'success') {
            orderHistoryModel.value = OrderHistoryModel.fromJson(json);
            errorInApiCall.value = false;
            isChannelLoading.value = false;

            // TODO: LOCAL DB
            // await DatabaseHelper.instance.insertJsonData(json);
          } else {
            errorInApiCall.value = true;
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          errorInApiCall.value = true;
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          errorInApiCall.value = true;
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          } else {}
        } else {
          errorInApiCall.value = true;
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      errorInApiCall.value = true;
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      isChannelLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      isChannelLoading.value = false;
    }
  }

  Rx<TeamMemberModel> teamMemberModel = TeamMemberModel().obs;

  Future<void> teamMemberService({
    bool? loading,
    required int rlID,
  }) async {
    try {
      // channelDataModel.value = ChannelDataModel();
      // if (loading ?? false) {
      isChannelLoading.value = true;
      errorInApiCall.value = false;
      // }
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isChannelLoading.value = false;
        errorInApiCall.value = true;
        fetchLocalChannelData();
      } else {
        final response = await MitService.teamMemberService(rlId: rlID.toString());
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getChannelDataApi json:--> $json");
          if (json['status'] == 'success') {
            teamMemberModel.value = TeamMemberModel.fromJson(json);
            errorInApiCall.value = false;
            isChannelLoading.value = false;

            // await DatabaseHelper.instance.insertJsonData(json);
          } else {
            errorInApiCall.value = true;
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          errorInApiCall.value = true;
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          errorInApiCall.value = true;
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          } else {}
        } else {
          errorInApiCall.value = true;
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      errorInApiCall.value = true;
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      isChannelLoading.value = false;

      log("getOrdersHistoryService e:- $e st:- $st");
    } finally {
      isChannelLoading.value = false;
    }
  }

  Rx<ChannelMilestonesModel> channelMilestonesModel = ChannelMilestonesModel().obs;

  Future<void> getMilestonesByChannelService({
    bool? loading,
    required int rlID,
  }) async {
    try {
      // channelDataModel.value = ChannelDataModel();
      // if (loading ?? false) {
      isChannelLoading.value = true;
      errorInApiCall.value = false;
      // }
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isChannelLoading.value = false;
        errorInApiCall.value = true;
      } else {
        final response = await MitService.getMilestonesByChannelService(rlId: rlID.toString());
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getChannelDataApi json:--> $json");
          if (json['status'] == 'success') {
            channelMilestonesModel.value = ChannelMilestonesModel.fromJson(json);
            errorInApiCall.value = false;
            isChannelLoading.value = false;

            // await DatabaseHelper.instance.insertJsonData(json);
          } else {
            errorInApiCall.value = true;
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          errorInApiCall.value = true;
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          errorInApiCall.value = true;
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          } else {}
        } else {
          errorInApiCall.value = true;
          AppSnackBar.showSnackBar(
            title: 'Error Status Code ${response.statusCode}',
            backgroundColor: AppColors.red,
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      errorInApiCall.value = true;
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: e.toString(),
        backgroundColor: AppColors.red,
      );
      isChannelLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      isChannelLoading.value = false;
    }
  }

  // Method to reset the submission status if the date changes
  Future<void> _checkAndResetSubmissionStatus() async {
    String? storedDate = AppSharedPreference.getLastSubmissionDate;

    if (storedDate != null) {
      DateTime savedDate = DateTime.parse(storedDate).toLocal(); // Convert stored UTC to local

      // Check if the saved date is not today
      if (!_isSameDay(DateTime.now(), savedDate)) {
        hasSubmittedData.value = false;
        AppSharedPreference.clearLastSubmissionDate(); // Clear the stored date
      }
    }
  }

  // Helper to compare if two dates are on the same calendar day
  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year && date1.month == date2.month && date1.day == date2.day;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getExternalPath();
    getRole();
    _checkAndResetSubmissionStatus(); // Check and reset submission status at startup
  }
}
