import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';

class AppSnackBar {
  static Future<void> showSnackBar({
    required String message,
    required String title,
    Color? backgroundColor,
    Color? textColor,
  }) async {
    Get.closeAllSnackbars();
    await Future.delayed(const Duration(milliseconds: 100));
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      borderRadius: 8,
      backgroundColor: backgroundColor ?? AppColors.error,
      animationDuration: const Duration(milliseconds: 500),
      barBlur: 10,
      duration: const Duration(seconds: 2),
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

  static Future<void> noInterNetSnackBar() async {
    Get.closeAllSnackbars();
    await Future.delayed(const Duration(milliseconds: 100));
    Get.snackbar(
      'Internet',
      'Check Your Internet Connection',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      borderRadius: 8,
      backgroundColor: AppColors.error,
      animationDuration: const Duration(milliseconds: 500),
      barBlur: 10,
      duration: const Duration(seconds: 2),
      colorText: AppColors.white,
      isDismissible: true,
    );
  }

  static Future<void> serverErrorSnackBar() async {
    Get.closeAllSnackbars();
    await Future.delayed(const Duration(milliseconds: 100));
    Get.snackbar(
      'Error',
      'Server Error',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      borderRadius: 8,
      backgroundColor: AppColors.error,
      animationDuration: const Duration(milliseconds: 500),
      barBlur: 10,
      duration: const Duration(seconds: 2),
      colorText: AppColors.white,
      isDismissible: true,
    );
  }
}
