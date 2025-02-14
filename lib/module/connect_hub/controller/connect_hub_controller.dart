import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/connect_hub_model.dart' as data;
import 'package:mark_app/model/connect_hub_type_model.dart';
import 'package:mark_app/module/connect_hub/service/connect_service.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';

import '../../../model/connect_hub_detail_model.dart';

class ConnectHubController extends GetxController {
  RxBool isConnectHubTypeLoading = false.obs;
  RxInt selectedIndexType = 1.obs;

  Rx<ConnectHubTypeModel> connectHubTypeModel = ConnectHubTypeModel().obs;

  Rx<ConnectHubDetailModel> connectHubDetailModel = ConnectHubDetailModel().obs;

  RxBool isConnectLoading = false.obs;
  RxBool isConnectOnceLoading = false.obs;

  RxBool isConnectHubDetailLoading = false.obs;

  RxBool connectHasMoreData = true.obs;
  RxInt connectCurrentPage = 1.obs;

  Rx<data.ConnectHubModel> connectHubModel = data.ConnectHubModel().obs;

  Future<void> geConnectHubTypeApi() async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isConnectHubTypeLoading.value = false;
      } else {
        final response = await ConnectService.getConnectHubTypeService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("geConnectHubTypeApi json:--> $json");
          if (json['status'] == 'success') {
            connectHubTypeModel.value = ConnectHubTypeModel.fromJson(json);

            final id = connectHubTypeModel.value.data?[0].id ?? 0;
            selectedIndexType.value = id;
            update();
            await geConnectHubApi(page: 1, type: id);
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
      isConnectHubTypeLoading.value = false;

      log("geConnectHubTypeApi e:- $e st:- $st");
    } finally {
      isConnectHubTypeLoading.value = false;
    }
  }

  Future<void> geConnectHubApi({int? type, required int page, String? query}) async {
    try {
      isConnectLoading.value = true;

      if (page == 1) {
        // Reset the comment list and pagination state
        connectHubModel.value = data.ConnectHubModel(
          data: data.Data(data: <data.ConnectDataList>[]),
        );
        connectHasMoreData.value = true;
        isConnectOnceLoading.value=true;
      }

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isConnectLoading.value = false;
        return;
      }

      if (!connectHasMoreData.value) {
        AppSnackBar.showSnackBar(
          title: AppString().noMoreDataAvailable,
          message: AppString().youHaveReachedTheLastPage,
        );
        isConnectLoading.value = false;
        return;
      }

      final response = await ConnectService.getConnectList(page: page, type: type ?? 0, query: query ?? '');

      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));

        if (json['status'] == 'success') {
          var newComments = data.ConnectHubModel.fromJson(json).data;
          isConnectOnceLoading.value=false;
          if (newComments?.data != null && newComments!.data!.isNotEmpty) {
            connectHubModel.update((model) {
              model?.data?.data?.addAll(newComments.data!);
            });

            if (newComments.nextPageUrl == null || newComments.currentPage == newComments.lastPage) {
              connectHasMoreData.value = false;
              // AppSnackBar.showSnackBar(
              //   title: 'No more data available',
              //   backgroundColor: AppColors.red,
              //   message: 'You have reached the last page.',
              //
              // );
            } else {
              connectCurrentPage.value = newComments.currentPage! + 1;
            }
          } else {
            connectHasMoreData.value = false;
            // AppSnackBar.showSnackBar(
            //   title: 'No data found',
            //   backgroundColor: AppColors.red,
            //   message: 'There are no data for this type.',
            // );
          }
        } else {
          AppSnackBar.showSnackBar(
            title: AppString().errorWord,
            message: json["message"],
          );
        }
      } else if (response.statusCode == 429) {
        log('${response.statusCode}');
      } else {
        AppSnackBar.showSnackBar(
          title: '${AppString().errorStatusCode} ${response.statusCode}',
          message: response.body,
        );
      }
    } catch (e,st) {
      if (e.toString().contains("Client is already closed")) {
        log(" e:- $e st:- $st");
      } else {
        AppSnackBar.showSnackBar(
          title: AppString().errorWord,
          message: e.toString(),
        );
      }
    } finally {
      isConnectLoading.value = false;
    }
  }

  Future<void> getConnectHubDetailsController(int id) async {
    try {
      isConnectHubDetailLoading.value = true;
      if (!await CheckInternetConnection().internetAvailable()) {
        isConnectHubDetailLoading.value = false;
      } else {
        final response = await ConnectService.getConnectHubDetailService(id);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getConnectHubDetailsController json:--> $json");
          if (json['status'] == 'success') {
            final data = ConnectHubDetailModel.fromJson(json);
            connectHubDetailModel.value = data;
          } else {
            AppSnackBar.showSnackBar(
              title: AppString().errorWord,
              message: json["message"],
            );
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
      isConnectHubDetailLoading.value = false;
      log("getConnectHubDetailsController e:- $e st:- $st");
    } finally {
      isConnectHubDetailLoading.value = false;
    }
  }
}
