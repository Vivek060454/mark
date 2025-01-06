import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';

class AppSnackBar {
  static void showSnackBar({
    required String message,
    required String title,
    Color? backgroundColor,
    Color? textColor,
  }) {
    Get.closeAllSnackbars();
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      borderRadius: 8,
      backgroundColor: backgroundColor ?? AppColors.red.withOpacity(0.7),
      animationDuration: const Duration(milliseconds: 500),
      barBlur: 10,
      colorText: textColor ?? AppColors.white,
      isDismissible: true,
      messageText: Text(
        message,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: textColor ?? AppColors.white,
        ),
      ),
    );
  }

  static void noInterNetSnackBar() {
    Get.closeAllSnackbars();
    Get.snackbar(
      'Internet',
      'Check Your Internet Connection',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      borderRadius: 8,
      backgroundColor: AppColors.red.withOpacity(0.7),
      animationDuration: const Duration(milliseconds: 500),
      barBlur: 10,
      colorText: AppColors.white,
      isDismissible: true,
    );
  }

  static void serverErrorSnackBar() {
    Get.closeAllSnackbars();
    Get.snackbar(
      'Error',
      'Server Error',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      borderRadius: 8,
      backgroundColor: AppColors.red.withOpacity(0.7),
      animationDuration: const Duration(milliseconds: 500),
      barBlur: 10,
      colorText: AppColors.white,
      isDismissible: true,
    );
  }
}
