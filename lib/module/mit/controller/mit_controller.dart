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
import 'package:mark_app/model/delete_outlet_model.dart';
import 'package:mark_app/model/edit_channel_data_model.dart';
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
import 'package:mark_app/utils/strings_utils.dart';
import 'package:path_provider/path_provider.dart';

class MitController extends GetxController {
  TextEditingController outletNameCon = TextEditingController();
  RxList<RxList<String>> argDataList = <RxList<String>>[].obs;
  RxList<RxList<String>> beforeImageList = <RxList<String>>[].obs;
  RxList<bool>? isExpand = <bool>[].obs;
  RxList<RxString> answerList = <RxString>[RxString('')].obs;
  RxString imageSelected = ''.obs;
  int currentTaskPage = 0;
  RxInt channelIndex = (-1).obs;
  RxBool isConnectWithRlLoading = false.obs;
  RxBool roleId = false.obs;
  RxBool isLoadingImages = false.obs;
  RxBool isChannelApiCalled = false.obs;

  getRole() {
    if (AppSharedPreference.getRoleId == 2) {
      roleId.value = true;
    } else if (AppSharedPreference.getRlId != null) {
      roleId.value = true;
    } else {
      roleId.value = false;
    }
    log('getRole id ${roleId.value} ${AppSharedPreference.getRlId}');
  }

  clearCons({bool? isEdit}) {
    imageSelected.value = '';
    selectChannel.value = '';
    selectChannelId.value = '';
    channelIndex.value = (-1);
    argDataList.clear();
    beforeImageList.clear();
    answerList.clear();
    if (isEdit != true) {
      outletNameCon.clear();
    }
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
      if (loading ?? false) {
        isEditDataLoading.value = true;
      }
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
              title: AppString().errorWord,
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
            title: AppString().errorWord,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          } else {
            fetchLocalChannelData();
          }
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          errorInApiCall.value = true;
          fetchLocalChannelData();
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      errorInApiCall.value = true;
      fetchLocalChannelData();
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isChannelLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      isChannelLoading.value = false;
    }
  }

  RxBool isEditDataLoading = false.obs;
  Rx<EditChannelDataModel> editFormDataModel = EditChannelDataModel().obs;

  Future<void> getEditFormDataApi(String orderId) async {
    try {
      // channelDataModel.value = ChannelDataModel();
      // if (loading ?? false) {
      isEditDataLoading.value = true;
      isChannelLoading.value = true;
      // }

      final response = await MitService.getEditFormDataService(orderId);
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        log("getEditChannelDataService json:--> $json");
        if (json['status'] == 'success') {
          editFormDataModel.value = EditChannelDataModel.fromJson(json);
          isEditDataLoading.value = false;
          isChannelLoading.value = false;

          // Get.to(const TaskFormScreen(
          //   isEdit: true,
          // ));
        } else {
          errorInApiCall.value = true;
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
        } else {}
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
      isEditDataLoading.value = false;
      isChannelLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      isEditDataLoading.value = false;
      isChannelLoading.value = false;
    }
  }

  Future<void> connectWithRlController({
    required String rlID,
    required int userID,
  }) async {
    try {
      isConnectWithRlLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isConnectWithRlLoading.value = false;
      } else {
        final response = await MitService.connectWithRl(rlID: rlID, userID: userID);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("connectWithRlController json:--> $json");
          if (json['status'] == 'success') {
            AppSnackBar.showSnackBar(
              // isFromHomeOrSharePost: true,
              title: AppString().success,
              message: json["message"],
              backgroundColor: AppColors.successColour,
            );
            await AppSharedPreference.setRlId(rlID);
            isConnectWithRlLoading.value = false;
            Get.offAll(() => const CongratulationsScreen());
          } else {
            Get.back();
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
            isConnectWithRlLoading.value = false;
          }
        } else if (response.statusCode == 500) {
          Get.back();
          AppSnackBar.serverErrorSnackBar();
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));

          if (response.statusCode == 401) {
            logoutHelper();
          } else {
            Get.back();
          }
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          Get.back();
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      Get.back();
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isConnectWithRlLoading.value = false;

      log("writeCommentController e:- $e st:- $st");
    } finally {
      isConnectWithRlLoading.value = false;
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
        //   backgroundColor: AppColors.successColour,
        // );
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().noData,
          message: AppString().noChannelDataFoundInLocalStorage,
        );
      }
    } catch (e, st) {
      log('Error fetching data from local storage: $e $st');
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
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
    } finally {
      compressing.value = false;
    }
    return null;
  }

  /// offline form data
  var outlets = <Outlet>[].obs;

  Future<void> fetchOutlets({bool? navigation}) async {
    try {
      outlets.clear();
      outlets.value = await DatabaseHelper.instance.fetchOutlets();
      // log('filteredData --- outlets ${outlets.length}');

      // isSubmitLoading.value = false;
      if (!await CheckInternetConnection().internetAvailable()) {
        isSubmitLoading.value = false;
        clearCons();
        // Navigator.pop(Get.context!);
        Navigator.pop(Get.context!);
      } else {
        var filteredData = outlets.where((element) => element.isSynced == false).toList();
        // log('filteredData --- ${filteredData.length}');
        if (filteredData.isNotEmpty) {
          for (var a in filteredData) {
            await submitFormDataApi(
              orderID: a.orderId,
              offlineDataId: a.id,
              outletName: a.outletName,
              channelId: a.channelId,
              userId: a.userId,
              createdAt: a.createdAt,
              milestoneId1: a.ml1Que,
              milestoneId2: a.ml2Que,
              milestoneId3: a.ml3Que,
              milestoneId4: a.ml4Que,
              milestoneId5: a.ml5Que,
              milestoneAnswer1: a.ml1Ans,
              milestoneAnswer2: a.ml2Ans,
              milestoneAnswer3: a.ml3Ans,
              milestoneAnswer4: a.ml4Ans,
              milestoneAnswer5: a.ml5Ans,
              milestoneImage1: a.ml1Img,
              milestoneImage2: a.ml2Img,
              milestoneImage3: a.ml3Img,
              milestoneImage4: a.ml4Img,
              milestoneImage5: a.ml5Img,
              milestoneBeforeImage1: a.ml1Before,
              milestoneBeforeImage2: a.ml2Before,
              milestoneBeforeImage3: a.ml3Before,
              milestoneBeforeImage4: a.ml4Before,
              milestoneBeforeImage5: a.ml5Before,
              navigation: navigation,
            );
          }
        }
      }
    } catch (e) {
      isSubmitLoading.value = false;
    }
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
    String? orderID,
    int? offlineDataId,
    String? outletName,
    String? channelId,
    String? userId,
    String? createdAt,
    String? milestoneId1,
    String? milestoneId2,
    String? milestoneId3,
    String? milestoneId4,
    String? milestoneId5,
    String? milestoneId6,
    String? milestoneId7,
    String? milestoneId8,
    String? milestoneId9,
    String? milestoneId10,
    String? milestoneId11,
    String? milestoneId12,
    String? milestoneId13,
    String? milestoneId14,
    String? milestoneId15,
    String? milestoneId16,
    String? milestoneId17,
    String? milestoneId18,
    String? milestoneId19,
    String? milestoneId20,
    String? milestoneId21,
    String? milestoneId22,
    String? milestoneId23,
    String? milestoneId24,
    String? milestoneId25,
    String? milestoneAnswer1,
    String? milestoneAnswer2,
    String? milestoneAnswer3,
    String? milestoneAnswer4,
    String? milestoneAnswer5,
    String? milestoneAnswer6,
    String? milestoneAnswer7,
    String? milestoneAnswer8,
    String? milestoneAnswer9,
    String? milestoneAnswer10,
    String? milestoneAnswer11,
    String? milestoneAnswer12,
    String? milestoneAnswer13,
    String? milestoneAnswer14,
    String? milestoneAnswer15,
    String? milestoneAnswer16,
    String? milestoneAnswer17,
    String? milestoneAnswer18,
    String? milestoneAnswer19,
    String? milestoneAnswer20,
    String? milestoneAnswer21,
    String? milestoneAnswer22,
    String? milestoneAnswer23,
    String? milestoneAnswer24,
    String? milestoneAnswer25,
    List<String>? milestoneImage1,
    List<String>? milestoneImage2,
    List<String>? milestoneImage3,
    List<String>? milestoneImage4,
    List<String>? milestoneImage5,
    List<String>? milestoneImage6,
    List<String>? milestoneImage7,
    List<String>? milestoneImage8,
    List<String>? milestoneImage9,
    List<String>? milestoneImage10,
    List<String>? milestoneImage11,
    List<String>? milestoneImage12,
    List<String>? milestoneImage13,
    List<String>? milestoneImage14,
    List<String>? milestoneImage15,
    List<String>? milestoneImage16,
    List<String>? milestoneImage17,
    List<String>? milestoneImage18,
    List<String>? milestoneImage19,
    List<String>? milestoneImage20,
    List<String>? milestoneImage21,
    List<String>? milestoneImage22,
    List<String>? milestoneImage23,
    List<String>? milestoneImage24,
    List<String>? milestoneImage25,
    List<String>? milestoneBeforeImage1,
    List<String>? milestoneBeforeImage2,
    List<String>? milestoneBeforeImage3,
    List<String>? milestoneBeforeImage4,
    List<String>? milestoneBeforeImage5,
    List<String>? milestoneBeforeImage6,
    List<String>? milestoneBeforeImage7,
    List<String>? milestoneBeforeImage8,
    List<String>? milestoneBeforeImage9,
    List<String>? milestoneBeforeImage10,
    List<String>? milestoneBeforeImage11,
    List<String>? milestoneBeforeImage12,
    List<String>? milestoneBeforeImage13,
    List<String>? milestoneBeforeImage14,
    List<String>? milestoneBeforeImage15,
    List<String>? milestoneBeforeImage16,
    List<String>? milestoneBeforeImage17,
    List<String>? milestoneBeforeImage18,
    List<String>? milestoneBeforeImage19,
    List<String>? milestoneBeforeImage20,
    List<String>? milestoneBeforeImage21,
    List<String>? milestoneBeforeImage22,
    List<String>? milestoneBeforeImage23,
    List<String>? milestoneBeforeImage24,
    List<String>? milestoneBeforeImage25,
    bool? navigation,
  }) async {
    try {
      isSubmitLoading.value = true;

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isSubmitLoading.value = false;
      } else {
        final response = await MitService.submitFormService(
          orderID: orderID,
          outletName: outletName,
          channelId: channelId,
          userId: userId,
          createdAt: createdAt,
          milestoneId1: milestoneId1,
          milestoneId2: milestoneId2,
          milestoneId3: milestoneId3,
          milestoneId4: milestoneId4,
          milestoneId5: milestoneId5,
          milestoneId6: milestoneId6,
          milestoneId7: milestoneId7,
          milestoneId8: milestoneId8,
          milestoneId9: milestoneId9,
          milestoneId10: milestoneId10,
          milestoneId11: milestoneId11,
          milestoneId12: milestoneId12,
          milestoneId13: milestoneId13,
          milestoneId14: milestoneId14,
          milestoneId15: milestoneId15,
          milestoneId16: milestoneId16,
          milestoneId17: milestoneId17,
          milestoneId18: milestoneId18,
          milestoneId19: milestoneId19,
          milestoneId20: milestoneId20,
          milestoneId21: milestoneId21,
          milestoneId22: milestoneId22,
          milestoneId23: milestoneId23,
          milestoneId24: milestoneId24,
          milestoneId25: milestoneId25,
          milestoneAnswer1: milestoneAnswer1,
          milestoneAnswer2: milestoneAnswer2,
          milestoneAnswer3: milestoneAnswer3,
          milestoneAnswer4: milestoneAnswer4,
          milestoneAnswer5: milestoneAnswer5,
          milestoneAnswer6: milestoneAnswer6,
          milestoneAnswer7: milestoneAnswer7,
          milestoneAnswer8: milestoneAnswer8,
          milestoneAnswer9: milestoneAnswer9,
          milestoneAnswer10: milestoneAnswer10,
          milestoneAnswer11: milestoneAnswer11,
          milestoneAnswer12: milestoneAnswer12,
          milestoneAnswer13: milestoneAnswer13,
          milestoneAnswer14: milestoneAnswer14,
          milestoneAnswer15: milestoneAnswer15,
          milestoneAnswer16: milestoneAnswer16,
          milestoneAnswer17: milestoneAnswer17,
          milestoneAnswer18: milestoneAnswer18,
          milestoneAnswer19: milestoneAnswer19,
          milestoneAnswer20: milestoneAnswer20,
          milestoneAnswer21: milestoneAnswer21,
          milestoneAnswer22: milestoneAnswer22,
          milestoneAnswer23: milestoneAnswer23,
          milestoneAnswer24: milestoneAnswer24,
          milestoneAnswer25: milestoneAnswer25,
          milestoneImage1: milestoneImage1,
          milestoneImage2: milestoneImage2,
          milestoneImage3: milestoneImage3,
          milestoneImage4: milestoneImage4,
          milestoneImage5: milestoneImage5,
          milestoneImage6: milestoneImage6,
          milestoneImage7: milestoneImage7,
          milestoneImage8: milestoneImage8,
          milestoneImage9: milestoneImage9,
          milestoneImage10: milestoneImage10,
          milestoneImage11: milestoneImage11,
          milestoneImage12: milestoneImage12,
          milestoneImage13: milestoneImage13,
          milestoneImage14: milestoneImage14,
          milestoneImage15: milestoneImage15,
          milestoneImage16: milestoneImage16,
          milestoneImage17: milestoneImage17,
          milestoneImage18: milestoneImage18,
          milestoneImage19: milestoneImage19,
          milestoneImage20: milestoneImage20,
          milestoneImage21: milestoneImage21,
          milestoneImage22: milestoneImage22,
          milestoneImage23: milestoneImage23,
          milestoneImage24: milestoneImage24,
          milestoneImage25: milestoneImage25,
          milestoneBeforeImage1: milestoneBeforeImage1,
          milestoneBeforeImage2: milestoneBeforeImage2,
          milestoneBeforeImage3: milestoneBeforeImage3,
          milestoneBeforeImage4: milestoneBeforeImage4,
          milestoneBeforeImage5: milestoneBeforeImage5,
          milestoneBeforeImage6: milestoneBeforeImage6,
          milestoneBeforeImage7: milestoneBeforeImage7,
          milestoneBeforeImage8: milestoneBeforeImage8,
          milestoneBeforeImage9: milestoneBeforeImage9,
          milestoneBeforeImage10: milestoneBeforeImage10,
          milestoneBeforeImage11: milestoneBeforeImage11,
          milestoneBeforeImage12: milestoneBeforeImage12,
          milestoneBeforeImage13: milestoneBeforeImage13,
          milestoneBeforeImage14: milestoneBeforeImage14,
          milestoneBeforeImage15: milestoneBeforeImage15,
          milestoneBeforeImage16: milestoneBeforeImage16,
          milestoneBeforeImage17: milestoneBeforeImage17,
          milestoneBeforeImage18: milestoneBeforeImage18,
          milestoneBeforeImage19: milestoneBeforeImage19,
          milestoneBeforeImage20: milestoneBeforeImage20,
          milestoneBeforeImage21: milestoneBeforeImage21,
          milestoneBeforeImage22: milestoneBeforeImage22,
          milestoneBeforeImage23: milestoneBeforeImage23,
          milestoneBeforeImage24: milestoneBeforeImage24,
          milestoneBeforeImage25: milestoneBeforeImage25,
        );
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("submitFormDataApi json:--> $json");
          if (json['status'] == 'success') {
            isSubmitLoading.value = false;
            AppSnackBar.showSnackBar(
              // isFromHomeOrSharePost: true,
              title: AppString().success,
              backgroundColor: AppColors.successColour,
              message: json["message"],
            );
            await DatabaseHelper.instance.updateOutlet(offlineDataId ?? 0, 1);
            await DatabaseHelper.instance.deleteOutlet(offlineDataId ?? 0);
            currentPage.value = 1;
            getOrdersHistoryService(pageNo: 1);
            if (navigation != false) {
              // Navigator.pop(Get.context!);
              Navigator.pop(Get.context!);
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
      isSubmitLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      isSubmitLoading.value = false;
      isChannelApiCalled.value = false;
    }
  }

  Future<bool> uploadImageAsPost({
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
              // isFromHomeOrSharePost: true,
              title: AppString().success,
              backgroundColor: AppColors.successColour,
              message: json["message"],
            );
            return true;
            // await DatabaseHelper.instance.updateOutlet(offlineDataId ?? 0, 1);
            // await DatabaseHelper.instance.deleteOutlet(offlineDataId ?? 0);
            // hasSubmittedData.value = true;
            // lastSubmissionDate.value = DateTime.now(); // Local timezone
            // await AppSharedPreference.setLastSubmissionDate(
            //     lastSubmissionDate.value.toIso8601String());
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
            return false;
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
          return false;
        } else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          }
          return false;
        } else {
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
          return false;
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
      log('$e,$st');
      isSubmitLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
      return false;
    } finally {
      clearCons();
      isSubmitLoading.value = false;
    }
    return false;
  }

  Rx<OrderHistoryModel> orderHistoryModel = OrderHistoryModel().obs;
  RxBool orderHistoryLoading = false.obs;

  // Pagination variables
  RxInt currentPage = 1.obs;
  RxBool isLoadingMore = false.obs;

  Future<void> getOrdersHistoryService({bool? loading, int? pageNo}) async {
    try {
      if (pageNo == 1) {
        orderHistoryLoading.value = true;
      } else {
        isLoadingMore.value = true;
      }
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        orderHistoryLoading.value = false;
      } else {
        final response = await MitService.getOrdersHistoryService(pageNo: pageNo);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getOrdersHistoryService json:--> $json");
          if (json['status'] == 'success') {
            final newOrderHistory = OrderHistoryModel.fromJson(json);
            // orderHistoryModel.value = OrderHistoryModel.fromJson(json);
            if (pageNo == 1) {
              orderHistoryModel.value = newOrderHistory;
            } else {
              orderHistoryModel.value.data?.data?.addAll(newOrderHistory.data?.data ?? []);
              orderHistoryModel.value.data?.currentPage = newOrderHistory.data?.currentPage;
              orderHistoryModel.value.data?.nextPageUrl = newOrderHistory.data?.nextPageUrl;
            }
            orderHistoryLoading.value = false;
            // Get.forceAppUpdate();
            // TODO: LOCAL DB
            // await DatabaseHelper.instance.insertJsonData(json);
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
          } else {}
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
      orderHistoryLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      orderHistoryLoading.value = false;
    }
  }

  Rx<TeamMemberModel> teamMemberModel = TeamMemberModel().obs;

  Future<void> teamMemberService({
    bool? loading,
    required String rlID,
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
        // fetchLocalChannelData();
      } else {
        final response = await MitService.teamMemberService(rlId: rlID.toString());
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getChannelDataApi json:--> $json");
          print('getRlId --- ${AppSharedPreference.getRlId}');
          if (json['status'] == 'success') {
            teamMemberModel.value = TeamMemberModel.fromJson(json);
            errorInApiCall.value = false;
            isChannelLoading.value = false;

            // await DatabaseHelper.instance.insertJsonData(json);
          } else {
            errorInApiCall.value = true;
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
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
            title: AppString().errorWord,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          } else {}
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          errorInApiCall.value = true;
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      errorInApiCall.value = true;
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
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
              title: AppString().errorWord,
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
            title: AppString().errorWord,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          } else {}
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          errorInApiCall.value = true;
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      errorInApiCall.value = true;
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isChannelLoading.value = false;

      log("getChannelDataApi e:- $e st:- $st");
    } finally {
      isChannelLoading.value = false;
    }
  }

  Rx<DeleteOutletModel> deleteOutletModel = DeleteOutletModel().obs;

  Future<void> deleteOutlet({
    bool? loading,
    required String id,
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
        final response = await MitService.deleteOutletService(orderID: id.toString());
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("deleteOutlet json:--> $json");
          if (json['status'] == 'success') {
            deleteOutletModel.value = DeleteOutletModel.fromJson(json);
            errorInApiCall.value = false;
            AppSnackBar.showSnackBar(
              title: AppString().success,
              message: json["message"],
            );

            /// Refresh data
            await getOrdersHistoryService(pageNo: 1);
            orderHistoryModel.refresh();
            update(); // Ensure UI updates in GetX
            isChannelLoading.value = false;
            // await DatabaseHelper.instance.insertJsonData(json);
          } else {
            errorInApiCall.value = true;
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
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
            title: AppString().errorWord,
            message: json["message"],
          );
          if (response.statusCode == 401) {
            logoutHelper();
          } else {}
        } else if (response.statusCode == 429) {
          log('${response.statusCode}');
        } else {
          errorInApiCall.value = true;
          AppSnackBar.showSnackBar(
            title: '${AppString().errorStatusCode} ${response.statusCode}',
            message: response.body,
          );
        }
      }
    } catch (e, st) {
      errorInApiCall.value = true;
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
      isChannelLoading.value = false;

      log("deleteOutlet e:- $e st:- $st");
    } finally {
      isChannelLoading.value = false;
    }
  }

  Future<void> checkAndClearRlData() async {
    if (AppSharedPreference.getRoleId != 2) {
      String currentDate = DateTime.now().toLocal().toString().substring(0, 10);
      String? lastOpenedDate = AppSharedPreference.getLastSubmissionDate ?? '';
      print('currentDate --- $currentDate ---- $lastOpenedDate');
      if (lastOpenedDate != currentDate) {
        AppSharedPreference.clearRlIdKey();
        print('clall -- ');
        getRole();
        Get.forceAppUpdate();
        await AppSharedPreference.setLastSubmissionDate(currentDate);
      } else if ((lastOpenedDate ?? '').isEmpty) {
        print('clall -- 22');

        await AppSharedPreference.setLastSubmissionDate(currentDate);
      }
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getExternalPath();
  }
}
