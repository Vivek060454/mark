import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../helper/check_internet_connection.dart';
import '../../../helper/logout_helper.dart';
import '../../../helper/snackbar_helper.dart';
import '../../../model/ou_dashboard_data_model.dart';
import '../../../utils/app_colors.dart';
import '../service/mit_dashboard_service.dart';

class MitDashboardController extends GetxController {
  RxDouble currentHeight = 0.0.obs;
  RxInt totalExecution = 0.obs;
  Rx<OuDashboardModel> ouDashboardModel = OuDashboardModel().obs;
  RxBool isOuLoading = false.obs;
  RxInt currentIndex = 0.obs; // Track the current index
  RxInt currentStep = 0.obs; // Track the current step (1 to 4)
  Future<void> getOuApi() async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isOuLoading.value = false;
      } else {
        final response = await MitBoardService.getOuService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getOuApi json:--> $json");
          if (json['status'] == 'success') {
            ouDashboardModel.value = OuDashboardModel.fromJson(json);
            totalExecution.value = ouDashboardModel.value.totalExecution ?? 0;
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        }
        else if (response.statusCode == 429) {
          log('erorr/////${response.statusCode}');
        }
        else if (response.statusCode == 401 || response.statusCode == 408) {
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
      isOuLoading.value = false;

      log("getOuApi e:- $e st:- $st");
    } finally {
      isOuLoading.value = false;
    }
  }

  Future<void> getCountryApi(int? id) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isOuLoading.value = false;
      } else {
        final response = await MitBoardService.getCountryService(id);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getCountryApi json:--> $json");
          if (json['status'] == 'success') {
            ouDashboardModel.value = OuDashboardModel.fromJson(json);
            totalExecution.value = ouDashboardModel.value.totalExecution ?? 0;
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        }

        else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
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
      isOuLoading.value = false;

      log("getCountryApi e:- $e st:- $st");
    } finally {
      isOuLoading.value = false;
    }
  }

  Future<void> getThirdApi(int? id) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isOuLoading.value = false;
      } else {
        final response = await MitBoardService.getThirdLevelService(id);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getThirdApi json:--> $json");
          if (json['status'] == 'success') {
            ouDashboardModel.value = OuDashboardModel.fromJson(json);
            totalExecution.value = ouDashboardModel.value.totalExecution ?? 0;
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        }

        else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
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
      isOuLoading.value = false;

      log("getThirdApi e:- $e st:- $st");
    } finally {
      isOuLoading.value = false;
    }
  }

  Future<void> getFourthApi(int? id) async {
    try {
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isOuLoading.value = false;
      } else {
        final response = await MitBoardService.getFourthLevelService(id);
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getFourthApi json:--> $json");
          if (json['status'] == 'success') {
            ouDashboardModel.value = OuDashboardModel.fromJson(json);
            totalExecution.value = ouDashboardModel.value.totalExecution ?? 0;
          } else {
            AppSnackBar.showSnackBar(
              title: 'Error',
              backgroundColor: AppColors.red,
              message: json["message"],
            );
          }
        } else if (response.statusCode == 500) {
          AppSnackBar.serverErrorSnackBar();
        }

        else if (response.statusCode == 401 || response.statusCode == 408) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          AppSnackBar.showSnackBar(
            title: 'Error',
            backgroundColor: AppColors.red,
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
      isOuLoading.value = false;

      log("getFourthApi e:- $e st:- $st");
    } finally {
      isOuLoading.value = false;
    }
  }

  void fetchDataForStep(int index, int id) {
    switch (currentStep.value) {
      case 1:
        getCountryApi(id);
        break;
      case 2:
        getThirdApi(id);
        break;
      case 3:
        getFourthApi(id);
        break;
      default:
        break;
    }
  }

  void onItemTapped(int index, int id) {
    // setState(() {
      currentIndex.value = index;
      log('gh//${index}');
      // Change the header text based on the selected index
      currentStep++; // Increment to next step
      fetchDataForStep(index, id); // Trigger appropriate API based on the step
    // });
  }
}
