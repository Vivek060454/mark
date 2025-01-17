import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/check_internet_connection.dart';
import 'package:mark_app/helper/logout_helper.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/gallery_model.dart';
import 'package:mark_app/module/executions/service/executions_service.dart';
import 'package:mark_app/utils/app_colors.dart';

import '../../../model/ou_model.dart';

class ExecutionsController extends GetxController {
  /// get gallery
  RxBool isGalleryLoading = false.obs;
  RxBool isOuLoading = false.obs;
  RxInt isGalleryApiCalled = 0.obs;
  Rx<GalleryModel> galleryModel = GalleryModel().obs;
  Rx<OuModel> ouModel = OuModel().obs;



  TextEditingController serach = TextEditingController();

  Future<void> getGalleryApi({bool? loading}) async {
    try {
      if (loading ?? false) {
        isGalleryLoading.value = true;
      }
      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isGalleryLoading.value = false;
      } else {
        final response = await ExecutionsService.getGalleryService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getGalleryApi json:--> $json");
          if (json['status'] == 'success') {
            galleryModel.value = GalleryModel.fromJson(json);
            // AppSnackBar.showSnackBar(
            //   title: 'Success',
            //   message: json["message"],
            //   backgroundColor: AppColors.green,
            // );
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
      isGalleryLoading.value = false;

      log("getGalleryApi e:- $e st:- $st");
    } finally {
      isGalleryApiCalled.value = 1;
      isGalleryLoading.value = false;
    }
  }

  Future<void> getOuApi() async {
    try {

      if (!await CheckInternetConnection().internetAvailable()) {
        AppSnackBar.noInterNetSnackBar();
        isOuLoading.value = false;
      } else {
        final response = await ExecutionsService.getOuService();
        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes));
          log("getOuApi json:--> $json");
          if (json['status'] == 'success') {
            ouModel.value = OuModel.fromJson(json);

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
      isOuLoading.value = false;

      log("getOuApi e:- $e st:- $st");
    } finally {
      isOuLoading.value = false;
    }
  }
}
