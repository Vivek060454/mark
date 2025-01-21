import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/id_name_model.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/outlet_model.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/camera_module/screen/face_detect_camera_screen.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_appBar.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/custom_textfield.dart';
import 'package:mark_app/widgets/drop_down_with_search.dart';
import 'package:mark_app/widgets/full_screen_image_view.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

class MitFormScreen extends StatefulWidget {
  const MitFormScreen({super.key});

  @override
  State<MitFormScreen> createState() => _MitFormScreenState();
}

class _MitFormScreenState extends State<MitFormScreen> {
  final MitController mitController = Get.find();
  final BottomNavController _bottomNavController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    mitController.clearCons();
    mitController.fetchOutlets();
    apiCall();
  }

  apiCall() async {
    await mitController.getChannelDataApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        titleWidget: Obx(
          () => AppText(
            text: "MIT Form (Stored data count - ${mitController.outlets.length.toString()})",
            fontWeight: FontWeight.w500,
            fontSize: 17.dp,
            color: AppColors.white,
            textAlign: TextAlign.center,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: SafeArea(
        child: Obx(
          () => SingleChildScrollView(
            child: mitController.isChannelLoading.value
                ? SizedBox(
                    height: MediaQuery.of(context).size.height / 1.2,
                    child: loadingWidget(),
                  )
                : (mitController.channelDataModel.value.data ?? []).isEmpty
                    ? SizedBox(
                        height: MediaQuery.of(context).size.height / 1.2,
                        child: Center(
                          child: AppText(
                            text: 'No Data Found...',
                            fontWeight: FontWeight.w400,
                            fontSize: 17.dp,
                            textAlign: TextAlign.center,
                            letterSpacing: 0.5,
                          ),
                        ),
                      )
                    : Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14.dp),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 20.dp),
                            AppText(
                              text: 'Outlet Name',
                              fontWeight: FontWeight.w500,
                              fontSize: 17.dp,
                              letterSpacing: 0.2,
                            ),
                            SizedBox(height: 10.dp),
                            CustomTextField(
                              contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                              hintText: "Enter Outlet Name",
                              textCapitalization: TextCapitalization.characters,
                              controller: mitController.outletNameCon,
                            ),
                            SizedBox(height: 20.dp),
                            AppText(
                              text: 'Select Channel',
                              fontWeight: FontWeight.w500,
                              fontSize: 17.dp,
                              letterSpacing: 0.2,
                            ),
                            SizedBox(height: 10.dp),
                            searchDropDown(
                              hintText: 'Select Channel',
                              dropDownList: mitController.channelList,
                              selectedValue: mitController.selectChannel,
                              onChanged: (IdNamePair? val) async {
                                if (val != null) {
                                  mitController.answerList.clear();
                                  mitController.argDataList.clear();
                                  mitController.selectChannel.value = val.name.toString();
                                  mitController.selectChannelId.value = val.id.toString();
                                  mitController.channelIndex.value = mitController.channelDataModel.value.data
                                          ?.indexWhere((data) => data.id == val.id) ??
                                      -1;
                                  for (var a in ((mitController.channelDataModel.value.data ??
                                              [])[mitController.channelIndex.value]
                                          .milestones ??
                                      [])) {
                                    mitController.answerList.add(RxString(''));
                                    mitController.argDataList.add(<String>[].obs);
                                  }
                                } else {
                                  mitController.channelIndex.value = -1;
                                  mitController.selectChannel.value = '';
                                  mitController.selectChannelId.value = '';
                                  mitController.answerList.clear();
                                  mitController.argDataList.clear();
                                }
                              },
                            ),
                            SizedBox(height: 20.dp),
                            if (mitController.selectChannelId.value.isNotEmpty &&
                                mitController.channelIndex.value != -1)
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: mitController.channelDataModel.value.data?[mitController.channelIndex.value]
                                        .milestones?.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  var data = mitController.channelDataModel.value
                                      .data?[mitController.channelIndex.value].milestones?[index];
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          AppText(
                                            text: 'Task ${index + 1}',
                                            fontWeight: FontWeight.w700,
                                            fontSize: 17.dp,
                                            letterSpacing: 0.2,
                                          ),
                                          const Spacer(),
                                          Obx(
                                            () => MyRippleEffectWidget(
                                              onTap: () {
                                                mitController.imageSelected.value = '$index';
                                              },
                                              child: Container(
                                                height: 20,
                                                width: 20,
                                                decoration: BoxDecoration(
                                                  color: mitController.imageSelected.value == '$index'
                                                      ? AppColors.primaryColor1
                                                      : AppColors.transparent,
                                                  border: Border.all(
                                                    color: AppColors.primaryColor1.withOpacity(0.6),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 20.dp),
                                        ],
                                      ),
                                      const Divider(height: 24),
                                      AppText(
                                        text: data?.title ?? '',
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16.dp,
                                        letterSpacing: 0.2,
                                      ),
                                      SizedBox(height: 5.dp),
                                      Wrap(
                                        children: List.generate(
                                          data?.milestoneoptions?.length ?? 0,
                                          (optionIndex) {
                                            return selectOptionRadio(
                                              title: data?.milestoneoptions?[optionIndex].option ?? '-',
                                              onTap: () {
                                                mitController.answerList[index].value =
                                                    (data?.milestoneoptions?[optionIndex].id ?? 0).toString();
                                                Get.forceAppUpdate();
                                                print(
                                                    ' mitController.answerList[index].value -- ${mitController.answerList[index].value}');
                                              },
                                              isSelected: RxBool(
                                                mitController.answerList[index].value ==
                                                    data?.milestoneoptions?[optionIndex].id.toString(),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 5.dp),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          !mitController.errorInApiCall.value
                                              ? squareNetworkCacheImgWidget(
                                                  imageUrl: data?.image ?? '',
                                                  radius: 8,
                                                )
                                              : squareFileImage(
                                                  imageUrl: data?.image ?? '',
                                                  radius: 8,
                                                ),
                                          SizedBox(width: 10.dp),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 5.dp),
                                              AppText(
                                                text: 'Capture photo (you may use reference image)',
                                                fontWeight: FontWeight.w500,
                                                fontSize: 10.dp,
                                                letterSpacing: 0.2,
                                              ),
                                              SizedBox(height: 10.dp),
                                              takeAPhotoRow(
                                                takeAPhotoOnTap: () async {
                                                  // mitController.argDataList[index].clear();

                                                  Get.to(() => FaceDetectCameraScreen(
                                                        index: index,
                                                      ));
                                                  // mitController.argDataList[index].value = await Get.to(
                                                  //   () => const FaceDetectCameraScreen(
                                                  //     fromMitForm: true,
                                                  //   ),
                                                  // );
                                                },
                                                argData: mitController.argDataList[index],
                                                noFileChosenOnTap: () {
                                                  if (mitController.argDataList[index].isNotEmpty) {
                                                    Get.dialog(
                                                      FullScreenImageViewer(
                                                        imageUrl: mitController.argDataList[index][0] ?? '',
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 30.dp),
                                    ],
                                  );
                                },
                              ),

                            /// submit button
                            SizedBox(height: 10.dp),
                            if (mitController.selectChannelId.value.isNotEmpty &&
                                (mitController.channelDataModel.value.data ?? []).isNotEmpty &&
                                mitController.channelIndex.value != -1 &&
                                (mitController.channelDataModel.value.data?[mitController.channelIndex.value]
                                            .milestones ??
                                        [])
                                    .isNotEmpty)
                              CustomButton(
                                onTap: mitController.isSubmitLoading.value
                                    ? () {}
                                    : () async {
                                        print(
                                            ' mitController.answerList[0].value -- ${mitController.answerList[0].value}');
                                        if (mitController.outletNameCon.text.trim().isEmpty) {
                                          AppSnackBar.showSnackBar(
                                            title: 'Error',
                                            message: 'Please add outlet name',
                                          );
                                        } else if (
                                            // Check if value contains only alphanumeric characters and spaces
                                            !RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(mitController.outletNameCon.text)) {
                                          AppSnackBar.showSnackBar(
                                            title: 'Error',
                                            message: 'Only letters, numbers, and spaces are allowed',
                                          );
                                        } else if (mitController.selectChannel.value.isEmpty ||
                                            mitController.selectChannelId.value.isEmpty) {
                                          AppSnackBar.showSnackBar(
                                            title: 'Error',
                                            message: 'Please select channel',
                                          );
                                        }
                                        // else if (mitController.answerList[0].value.isEmpty) {
                                        //   AppSnackBar.showSnackBar(
                                        //     title: 'Error',
                                        //     message: 'Please select the answer of task 1',
                                        //   );
                                        // } else if (mitController.answerList[1].value.isEmpty) {
                                        //   AppSnackBar.showSnackBar(
                                        //     title: 'Error',
                                        //     message: 'Please select the answer of task 2',
                                        //   );
                                        // } else if (mitController.answerList[2].value.isEmpty) {
                                        //   AppSnackBar.showSnackBar(
                                        //     title: 'Error',
                                        //     message: 'Please select the answer of task 3',
                                        //   );
                                        // } else if (mitController.argDataList[0].isEmpty) {
                                        //   AppSnackBar.showSnackBar(
                                        //     title: 'Error',
                                        //     message: 'Please take a photo for task 1',
                                        //   );
                                        // }
                                        // else if (mitController.argDataList[1].isEmpty) {
                                        //   AppSnackBar.showSnackBar(
                                        //     title: 'Error',
                                        //     message: 'Please take a photo for task 2',
                                        //   );
                                        // } else if (mitController.argDataList[2].isEmpty) {
                                        //   AppSnackBar.showSnackBar(
                                        //     title: 'Error',
                                        //     message: 'Please take a photo for task 3',
                                        //   );
                                        // } else if (mitController.imageSelected.value.isEmpty) {
                                        //   AppSnackBar.showSnackBar(
                                        //     title: 'Error',
                                        //     message: 'Please male sure you select one image as cover image',
                                        //   );
                                        // }
                                        else {
                                          bool answerListValidation =
                                              mitController.answerList.any((item) => item.isNotEmpty);
                                          bool imageListValidation =
                                              mitController.argDataList.any((item) => item.isNotEmpty);
                                          // Check if there are mismatched answers and images
                                          bool mismatchedAnswerImage = false;

// Assuming both lists have the same length; otherwise, handle length mismatch
                                          int maxLength = mitController.answerList.length;
                                          if (mitController.argDataList.length > maxLength) {
                                            maxLength = mitController.argDataList.length;
                                          }

                                          for (int i = 0; i < maxLength; i++) {
                                            bool hasAnswer = i < mitController.answerList.length &&
                                                mitController.answerList[i].isNotEmpty;
                                            bool hasImage = i < mitController.argDataList.length &&
                                                mitController.argDataList[i].isNotEmpty;

                                            // If there is an answer without an image or vice versa
                                            if ((hasAnswer && !hasImage) || (!hasAnswer && hasImage)) {
                                              mismatchedAnswerImage = true;
                                              break;
                                            }
                                          }
                                          if (!answerListValidation && !imageListValidation) {
                                            AppSnackBar.showSnackBar(
                                              title: 'Error',
                                              message: 'Please attempt at-least one task',
                                            );
                                          } else if (!answerListValidation) {
                                            AppSnackBar.showSnackBar(
                                              title: 'Error',
                                              message: 'Please fill answer of at-least one task',
                                            );
                                          } else if (!imageListValidation) {
                                            AppSnackBar.showSnackBar(
                                              title: 'Error',
                                              message: 'Please click at-least one image',
                                            );
                                          } else if (mismatchedAnswerImage) {
                                            AppSnackBar.showSnackBar(
                                              title: 'Error',
                                              message: 'You must click an image for the task you answered',
                                            );
                                          } else {
                                            if (mitController.answerList.length == 3) {
                                              final newOutlet = Outlet(
                                                outletName: mitController.outletNameCon.text,
                                                channelName: mitController.selectChannel.value,
                                                channelId: mitController.selectChannelId.value,
                                                ml1Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[0].id
                                                        .toString() ??
                                                    '',
                                                ml1Ans: mitController.answerList[0].value,
                                                ml1Img: mitController.argDataList[0],
                                                ml2Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[1].id
                                                        .toString() ??
                                                    '',
                                                ml2Ans: mitController.answerList[1].value,
                                                ml2Img: mitController.argDataList[1],
                                                ml3Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[2].id
                                                        .toString() ??
                                                    '',
                                                ml3Ans: mitController.answerList[2].value,
                                                ml3Img: mitController.argDataList[2],
                                                isApproved1: mitController.imageSelected.value == '0' ? '1' : '0',
                                                isApproved2: mitController.imageSelected.value == '1' ? '1' : '0',
                                                isApproved3: mitController.imageSelected.value == '2' ? '1' : '0',
                                                isApproved4: mitController.imageSelected.value == '3' ? '1' : '0',
                                                isApproved5: mitController.imageSelected.value == '4' ? '1' : '0',
                                                createdAt: DateTime.now().toString().split('.').first,
                                                isSynced: false,
                                                userId: AppSharedPreference.getUserId.toString(),
                                              );
                                              // log('newOutlet --- ${newOutlet.toMap()}');
                                              await mitController.addOutlet(newOutlet);
                                            } else if (mitController.answerList.length == 4) {
                                              final newOutlet = Outlet(
                                                outletName: mitController.outletNameCon.text,
                                                channelName: mitController.selectChannel.value,
                                                channelId: mitController.selectChannelId.value,
                                                ml1Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[0].id
                                                        .toString() ??
                                                    '',
                                                ml1Ans: mitController.answerList[0].value,
                                                ml1Img: mitController.argDataList[0],
                                                ml2Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[1].id
                                                        .toString() ??
                                                    '',
                                                ml2Ans: mitController.answerList[1].value,
                                                ml2Img: mitController.argDataList[1],
                                                ml3Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[2].id
                                                        .toString() ??
                                                    '',
                                                ml3Ans: mitController.answerList[2].value,
                                                ml3Img: mitController.argDataList[2],
                                                ml4Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[3].id
                                                        .toString() ??
                                                    '',
                                                ml4Ans: mitController.answerList[3].value,
                                                ml4Img: mitController.argDataList[3],
                                                isApproved1: mitController.imageSelected.value == '0' ? '1' : '0',
                                                isApproved2: mitController.imageSelected.value == '1' ? '1' : '0',
                                                isApproved3: mitController.imageSelected.value == '2' ? '1' : '0',
                                                isApproved4: mitController.imageSelected.value == '3' ? '1' : '0',
                                                isApproved5: mitController.imageSelected.value == '4' ? '1' : '0',
                                                createdAt: DateTime.now().toString().split('.').first,
                                                isSynced: false,
                                                userId: AppSharedPreference.getUserId.toString(),
                                              );
                                              // log('newOutlet --- ${newOutlet.toMap()}');
                                              await mitController.addOutlet(newOutlet);
                                            } else if (mitController.answerList.length == 5) {
                                              final newOutlet = Outlet(
                                                outletName: mitController.outletNameCon.text,
                                                channelName: mitController.selectChannel.value,
                                                channelId: mitController.selectChannelId.value,
                                                ml1Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[0].id
                                                        .toString() ??
                                                    '',
                                                ml1Ans: mitController.answerList[0].value,
                                                ml1Img: mitController.argDataList[0],
                                                ml2Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[1].id
                                                        .toString() ??
                                                    '',
                                                ml2Ans: mitController.answerList[1].value,
                                                ml2Img: mitController.argDataList[1],
                                                ml3Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[2].id
                                                        .toString() ??
                                                    '',
                                                ml3Ans: mitController.answerList[2].value,
                                                ml3Img: mitController.argDataList[2],
                                                ml4Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[3].id
                                                        .toString() ??
                                                    '',
                                                ml4Ans: mitController.answerList[3].value,
                                                ml4Img: mitController.argDataList[3],
                                                ml5Que: mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones?[4].id
                                                        .toString() ??
                                                    '',
                                                ml5Ans: mitController.answerList[4].value,
                                                ml5Img: mitController.argDataList[4],
                                                isApproved1: mitController.imageSelected.value == '0' ? '1' : '0',
                                                isApproved2: mitController.imageSelected.value == '1' ? '1' : '0',
                                                isApproved3: mitController.imageSelected.value == '2' ? '1' : '0',
                                                isApproved4: mitController.imageSelected.value == '3' ? '1' : '0',
                                                isApproved5: mitController.imageSelected.value == '4' ? '1' : '0',
                                                createdAt: DateTime.now().toString().split('.').first,
                                                isSynced: false,
                                                userId: AppSharedPreference.getUserId.toString(),
                                              );
                                              // log('newOutlet --- ${newOutlet.toMap()}');
                                              await mitController.addOutlet(newOutlet);
                                            }
                                          }
                                        }
                                      },
                                text: mitController.isSubmitLoading.value ? 'Loading' : 'Submit',
                                color: AppColors.primaryColor1,
                              ),
                            SizedBox(height: _bottomNavController.isKeyboardOpen.value ? 30.dp : 100.dp),
                          ],
                        ),
                      ),
          ),
        ),
      ),
    );
  }

  Widget takeAPhotoRow({
    void Function()? takeAPhotoOnTap,
    void Function()? noFileChosenOnTap,
    required RxList<String> argData,
  }) {
    return Row(
      children: [
        MyRippleEffectWidget(
          borderRadius: 4,
          onTap: takeAPhotoOnTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: AppColors.green,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: 'Take a Photo',
                fontWeight: FontWeight.w500,
                fontSize: 14.dp,
                letterSpacing: 0.2,
                color: AppColors.green,
              ),
            ),
          ),
        ),
        SizedBox(width: 10.dp),
        Obx(
          () => MyRippleEffectWidget(
            borderRadius: 4,
            onTap: noFileChosenOnTap,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: AppColors.green.withOpacity(0.1),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: AppText(
                  text: argData.isNotEmpty ? '   View File   ' : 'No File Chosen',
                  fontWeight: FontWeight.w500,
                  fontSize: 14.dp,
                  letterSpacing: 0.2,
                  color: AppColors.black.withOpacity(0.7),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget selectOptionRadio({
    required String title,
    required RxBool isSelected,
    required void Function() onTap,
  }) {
    return MyRippleEffectWidget(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 10.0, top: 5, bottom: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(
              () => Container(
                height: 12,
                width: 12,
                decoration: BoxDecoration(
                  color: isSelected.value ? AppColors.primaryColor1 : AppColors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primaryColor1.withOpacity(0.6),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            AppText(
              text: title,
              fontWeight: FontWeight.w500,
              fontSize: 15.dp,
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}
