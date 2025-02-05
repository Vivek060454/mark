import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/outlet_model.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

Future<void> selectCoverImage({required bool isEdit, String? orderId}) async {
  MitController mitController = Get.find();
  return showDialog(
    barrierColor: AppColors.white.withOpacity(0.93),
    context: Get.context!,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                SizedBox(height: 2.h),
                AppText(
                  text: AppString().selectExecutionImage,
                  fontSize: 18.dp,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppString.tcccFontFamilyName,
                  color: AppColors.blackTF,
                ),
                SizedBox(height: 2.h),
                Expanded(
                  child: ScrollbarTheme(
                    data: ScrollbarThemeData(
                      thumbColor: WidgetStateProperty.all(AppColors.redGradient1.withOpacity(0.7)),
                      thickness: WidgetStateProperty.all(8.0),
                      radius: const Radius.circular(8.0),
                    ),
                    child: Scrollbar(
                      thumbVisibility: true,
                      radius: const Radius.circular(8),
                      child: ListView.builder(
                        itemCount: mitController.argDataList.length,
                        itemBuilder: (context, index) {
                          if (mitController.argDataList[index].isEmpty) {
                            return const SizedBox();
                          }

                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisSpacing: 0.0,
                                crossAxisSpacing: 8.0,
                                childAspectRatio: 1.0,
                              ),
                              itemCount: mitController.argDataList[index].length,
                              itemBuilder: (context, secondIndex) {
                                return MyRippleEffectWidget(
                                  onTap: () {
                                    mitController.imageSelected.value = '$index+$secondIndex';
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: AppColors.dialogBorderGrey,
                                        width: 0.5,
                                      ),
                                      borderRadius: BorderRadius.circular(4.0),
                                    ),
                                    child: Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(4.0),
                                          child: SizedBox(
                                            width: double.infinity,
                                            height: double.infinity,
                                            child: Image.file(
                                              File(mitController.argDataList[index][secondIndex]),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.topRight,
                                          child: Padding(
                                            padding: const EdgeInsets.only(top: 5.0, right: 5),
                                            child: Obx(
                                              () => Container(
                                                height: 14,
                                                width: 14,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: AppColors.white.withOpacity(0.6),
                                                  ),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Container(
                                                  height: 14,
                                                  width: 14,
                                                  decoration: BoxDecoration(
                                                    color: mitController.imageSelected.value == '$index+$secondIndex'
                                                        ? AppColors.white
                                                        : AppColors.transparent,
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                CustomButton(
                  onTap: () async {
                    if (mitController.imageSelected.value.isEmpty) {
                      AppSnackBar.showSnackBar(
                        title: 'Error',
                        message: 'Please make sure you select one image as cover image',
                      );
                    } else {
                      Get.back();
                    }
                  },
                  text: AppString().submit,
                  height: 42.dp,
                  width: 160.dp,
                  color: AppColors.redGradient1,
                  textColor: AppColors.white,
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ),
      );
    },
  );
}
