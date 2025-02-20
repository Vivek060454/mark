import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/snackbar.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:another_flushbar/flushbar.dart';

class AppSnackBar {
  static Future<void> showSnackBar({
    required String message,
    required String title,
    Color? backgroundColor,
    Color? textColor,
    bool? isFromHomeOrSharePost,
  }) async {
    // Get.closeAllSnackbars();
    // CustomToast.showToast(title: message, status: isFromHomeOrSharePost ?? false);
    //  Ensure we get the correct overlay context
    final context = Get.overlayContext;
    if (context == null) {
      debugPrint("Overlay context not found! Cannot show toast.");
      return;
    }
    Future.delayed(
      const Duration(milliseconds: 300),
      () {
        CustomFlushBar.show(
            context: context,
            message: message,
            status: isFromHomeOrSharePost ?? false);
      },
    );

    // await Future.delayed(const Duration(milliseconds: 100));
    // Get.snackbar(
    //   title,
    //   message,
    //   snackPosition: SnackPosition.TOP,
    //   margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    //   borderRadius: 8,
    //   backgroundColor: backgroundColor ?? AppColors.error,
    //   animationDuration: const Duration(milliseconds: 500),
    //   barBlur: 10,
    //   duration: const Duration(seconds: 2),
    //   colorText: textColor ?? AppColors.white,
    //   isDismissible: true,
    //   messageText: Text(
    //     message,
    //     maxLines: 3,
    //     overflow: TextOverflow.ellipsis,
    //     style: TextStyle(
    //       color: textColor ?? AppColors.white,
    //     ),
    //   ),
    // );
  }

  static Future<void> noInterNetSnackBar() async {
    // Get.closeAllSnackbars();
    // await Future.delayed(const Duration(milliseconds: 100));
    // Get.snackbar(
    //   AppString().internet,
    //   AppString().checkYourInternetConnection,
    //   snackPosition: SnackPosition.TOP,
    //   margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    //   borderRadius: 8,
    //   backgroundColor: AppColors.error,
    //   animationDuration: const Duration(milliseconds: 500),
    //   barBlur: 10,
    //   duration: const Duration(seconds: 2),
    //   colorText: AppColors.white,
    //   isDismissible: true,
    // );
    final context = Get.overlayContext;
    if (context == null) {
      debugPrint("Overlay context not found! Cannot show toast.");
      return;
    }
    Future.delayed(
      const Duration(milliseconds: 300),
      () {
        CustomFlushBar.show(
            context: context,
            message: AppString().checkYourInternetConnection,
            status: false);
      },
    );
  }

  static Future<void> serverErrorSnackBar() async {
    // Get.closeAllSnackbars();
    // await Future.delayed(const Duration(milliseconds: 100));
    // Get.snackbar(
    //   AppString().errorWord,
    //   AppString().serverError,
    //   snackPosition: SnackPosition.TOP,
    //   margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    //   borderRadius: 8,
    //
    //   backgroundColor: AppColors.error,
    //   animationDuration: const Duration(milliseconds: 500),
    //   barBlur: 10,
    //   duration: const Duration(seconds: 2),
    //   colorText: AppColors.white,
    //   isDismissible: true,
    // );
    final context = Get.overlayContext;
    if (context == null) {
      debugPrint("Overlay context not found! Cannot show toast.");
      return;
    }
    Future.delayed(
      const Duration(milliseconds: 300),
      () {
        CustomFlushBar.show(
          context: context,
          message: AppString().serverError,
          status: false,
        );
      },
    );
  }
}
