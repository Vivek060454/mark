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

Future<void> selectCoverImage(bool isEdit) async {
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
                  text: AppString.selectExecutionImage,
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
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisSpacing: 0.0,
                                crossAxisSpacing: 8.0,
                                childAspectRatio: 1.0,
                              ),
                              itemCount: mitController.argDataList[index].length,
                              itemBuilder: (context, secondIndex) {
                                return MyRippleEffectWidget(
                                  onTap: () {
                                    mitController.imageSelected.value =
                                        '$index+$secondIndex';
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
                                              File(mitController.argDataList[index]
                                                  [secondIndex]),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.topRight,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                top: 5.0, right: 5),
                                            child: Obx(
                                              () => Container(
                                                height: 14,
                                                width: 14,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: AppColors.white
                                                        .withOpacity(0.6),
                                                  ),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Container(
                                                  height: 14,
                                                  width: 14,
                                                  decoration: BoxDecoration(
                                                    color: mitController
                                                                .imageSelected
                                                                .value ==
                                                            '$index+$secondIndex'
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
                        message:
                            'Please make sure you select one image as cover image',
                      );
                    } else {
                      Get.back();
                      ///
                      if (mitController.answerList.length == 3) {
                        final newOutlet = Outlet(
                          outletName: mitController.outletNameCon.text,
                          channelName: mitController.selectChannel.value,
                          channelId: mitController.selectChannelId.value,
                          ml1Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[0]
                                  .id
                                  .toString() ??
                              '',
                          ml1Ans: mitController.answerList[0].value,
                          ml1Img: mitController.argDataList[0],
                          ml2Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[1]
                                  .id
                                  .toString() ??
                              '',
                          ml2Ans: mitController.answerList[1].value,
                          ml2Img: mitController.argDataList[1],
                          ml3Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[2]
                                  .id
                                  .toString() ??
                              '',
                          ml3Ans: mitController.answerList[2].value,
                          ml3Img: mitController.argDataList[2],
                          isApproved1: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '0'
                              ? '1'
                              : '0',
                          isApproved2: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '1'
                              ? '1'
                              : '0',
                          isApproved3: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '2'
                              ? '1'
                              : '0',
                          isApproved4: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '3'
                              ? '1'
                              : '0',
                          isApproved5: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '4'
                              ? '1'
                              : '0',
                          createdAt: DateTime.now().toString().split('.').first,
                          isSynced: false,
                          userId: AppSharedPreference.getRlId.toString(),
                        );
                        // log('newOutlet --- ${newOutlet.toMap()}');
                        // await mitController.addOutlet(
                        //     newOutlet,'');
                        isEdit
                            ? await mitController.addOutlet(
                            newOutlet, mitController.editChannelDataModel.value.orders?.id
                            .toString()
                        )
                            : await mitController.addOutlet(newOutlet,'');
                      } else if (mitController.answerList.length == 4) {
                        final newOutlet = Outlet(
                          outletName: mitController.outletNameCon.text,
                          channelName: mitController.selectChannel.value,
                          channelId: mitController.selectChannelId.value,
                          ml1Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[0]
                                  .id
                                  .toString() ??
                              '',
                          ml1Ans: mitController.answerList[0].value,
                          ml1Img: mitController.argDataList[0],
                          ml2Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[1]
                                  .id
                                  .toString() ??
                              '',
                          ml2Ans: mitController.answerList[1].value,
                          ml2Img: mitController.argDataList[1],
                          ml3Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[2]
                                  .id
                                  .toString() ??
                              '',
                          ml3Ans: mitController.answerList[2].value,
                          ml3Img: mitController.argDataList[2],
                          ml4Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[3]
                                  .id
                                  .toString() ??
                              '',
                          ml4Ans: mitController.answerList[3].value,
                          ml4Img: mitController.argDataList[3],
                          isApproved1: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '0'
                              ? '1'
                              : '0',
                          isApproved2: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '1'
                              ? '1'
                              : '0',
                          isApproved3: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '2'
                              ? '1'
                              : '0',
                          isApproved4: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '3'
                              ? '1'
                              : '0',
                          isApproved5: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '4'
                              ? '1'
                              : '0',
                          createdAt: DateTime.now().toString().split('.').first,
                          isSynced: false,
                          userId: AppSharedPreference.getRlId.toString(),
                        );
                        // log('newOutlet --- ${newOutlet.toMap()}');
                        // await mitController.addOutlet(newOutlet,'');
                        isEdit
                            ? await mitController.addOutlet(
                            newOutlet, mitController.editChannelDataModel.value.orders?.id
                            .toString()
                        )
                            : await mitController.addOutlet(newOutlet,'');
                      } else if (mitController.answerList.length == 5) {
                        final newOutlet = Outlet(
                          outletName: mitController.outletNameCon.text,
                          channelName: mitController.selectChannel.value,
                          channelId: mitController.selectChannelId.value,
                          ml1Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[0]
                                  .id
                                  .toString() ??
                              '',
                          ml1Ans: mitController.answerList[0].value,
                          ml1Img: mitController.argDataList[0],
                          ml2Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[1]
                                  .id
                                  .toString() ??
                              '',
                          ml2Ans: mitController.answerList[1].value,
                          ml2Img: mitController.argDataList[1],
                          ml3Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[2]
                                  .id
                                  .toString() ??
                              '',
                          ml3Ans: mitController.answerList[2].value,
                          ml3Img: mitController.argDataList[2],
                          ml4Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[3]
                                  .id
                                  .toString() ??
                              '',
                          ml4Ans: mitController.answerList[3].value,
                          ml4Img: mitController.argDataList[3],
                          ml5Que: mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[4]
                                  .id
                                  .toString() ??
                              '',
                          ml5Ans: mitController.answerList[4].value,
                          ml5Img: mitController.argDataList[4],
                          isApproved1: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '0'
                              ? '1'
                              : '0',
                          isApproved2: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '1'
                              ? '1'
                              : '0',
                          isApproved3: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '2'
                              ? '1'
                              : '0',
                          isApproved4: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '3'
                              ? '1'
                              : '0',
                          isApproved5: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '4'
                              ? '1'
                              : '0',
                          createdAt: DateTime.now().toString().split('.').first,
                          isSynced: false,
                          userId: AppSharedPreference.getRlId.toString(),
                        );
                        // log('newOutlet --- ${newOutlet.toMap()}');
                        isEdit
                            ? await mitController.addOutlet(
                                newOutlet, mitController.editChannelDataModel.value.orders?.id
                            .toString()
                              )
                            : await mitController.addOutlet(newOutlet,'');
                      }
                    }
                  },
                  text: AppString.submit,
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
