import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:qr_flutter/qr_flutter.dart';

Future<void> enLargeQr() async {
  return showDialog(
    barrierColor: AppColors.white.withOpacity(0.93),
    context: Get.context!,
    builder: (context) => Dialog(
      insetPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: AppColors.dialogBorderGrey,
          width: 0.5,
        ),
        borderRadius: const BorderRadius.all(
          Radius.circular(6.0),
        ),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height / 2.3,
        width: MediaQuery.of(context).size.width - 30,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: QrImageView(
              padding: EdgeInsets.zero,
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: AppColors.primaryColor1,
              ),
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: AppColors.primaryColor1,
              ),
              data: (AppSharedPreference.getUserId ?? 0).toString(),
              version: QrVersions.auto,
              size: 300.dp,
            ),
          ),
        ),
      ),
    ),
  );
}
