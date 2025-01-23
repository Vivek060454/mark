import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/outlet_model.dart';
import 'package:mark_app/module/home/widget/menu_option_widget.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/widget/select_cover_image_dialog.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/launc_url.dart';
import 'package:mark_app/widgets/app_text.dart';

import '../../../model/channel_data_model.dart';
import '../../../utils/random_color.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/full_screen_image_view.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';
import '../../camera_module/screen/face_detect_camera_screen.dart';
import 'create_order_screen.dart';

class TaskFormScreen extends StatefulWidget {
  final bool isEdit;

  const TaskFormScreen({super.key, required this.isEdit});

  @override
  TaskFormScreenState createState() => TaskFormScreenState();
}

class TaskFormScreenState extends State<TaskFormScreen> {
  final MitController mitController = Get.find();

  @override
  void initState() {
    super.initState();

    if (widget.isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mitController.editChannelDataModel.value.data != null) {
          final data = mitController.editChannelDataModel.value.orders!;
          mitController.outletNameCon.text = data.outletName ?? '';
          mitController.selectChannel.value = data.channelName ?? '';
          mitController.selectChannelId.value = data.channelId.toString() ?? '';
          mitController.channelIndex.value = mitController
                  .channelDataModel.value.data
                  ?.indexWhere((channel) => channel.id == data.channelId) ??
              -1;
          mitController.answerList.value = data.ordertask
                  ?.map((milestone) =>
                      RxString(milestone.optionId.toString() ?? ''))
                  .toList() ??
              [];
          mitController.argDataList.value = data
                  .ordertask?.first.ordertaskimages
                  ?.map((milestone) {
                    log('ordertaskimages image:: ${milestone.image}');
                    return RxList<String>([milestone.image.toString() ?? '']);
                  })
                  .toList() ??
              [];
          mitController
              .channelDataModel
              .value
              .data?[mitController.channelIndex.value]
              .milestones
              ?.length = data.ordertask?.length ?? 0;
        }
        setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        actions: const [MenuOption()],
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.orangeColor),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  Image.asset(
                    'assets/icons/map.png',
                  ),
                  const SizedBox(width: 4),
                  const AppText(
                    text: "AFR",
                    fontSize: 18,
                    fontFamily: AppString.tcccFontFamilyName,
                  ),
                ],
              ),
            ),
            const Spacer(),
            Badge.count(
              count: 1,
              child: CircleAvatar(
                backgroundColor: AppColors.orangeColor.withOpacity(0.5),
                // Replace with actual image asset
                radius: 20,
                child: const Icon(Icons.person),
              ),
            ),
          ],
        ),
        leading: (AppSharedPreference.getOuShortName == null || AppSharedPreference.getOuShortName == "")
            ? Container()
            : Container(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              border: Border.all(color: AppColors.markColor), borderRadius: BorderRadius.circular(6)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(130.dp),
                  child: Image.file(
                    File(AppSharedPreference.getOfflineOuImage ?? ''),
                    height: 19.dp,
                    width: 19.dp,
                    errorBuilder: (context, error, stackTrace) => squareNetworkCacheImgWidget(
                      imageUrl: AppSharedPreference.getOnlineOuImage ?? '',
                      height: 22.dp,
                      width: 22.dp,
                    ),
                  ),
                ),
              ),
              // SizedBox(
              //   width: 6.dp,
              // ),
              AppText(
                text: AppSharedPreference.getOuShortName ?? '',
                fontWeight: FontWeight.w600,
                fontSize: 12.dp,
                color: AppColors.black,
              )
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: AppText(
                    text: mitController.outletNameCon.text,
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppString.tcccFontFamilyName,
                    color: AppColors.blackTextColor,
                  ),
                ),
                const SizedBox(width: 8),
                MyRippleEffectWidget(
                  onTap: () {

                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: AppColors.lightShadeGreyColor,
                        builder: (context) =>  CreateOrderScreen(isEdit: widget.isEdit,),
                      );

                  },
                  child: Image.asset(
                    'assets/icons/edit.png',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            AppText(
              text: mitController.selectChannel.value,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.black1TextColor,
            ),
            const SizedBox(height: 2),
            const Divider(
              thickness: 0.5,
            ),
            Row(
              children: [
                const AppText(
                  text: "You have ",
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackTextColor,
                ),
                Text(
                  "total ${mitController.channelDataModel.value.data?.first.milestones?.length ?? 0} tasks",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: AppColors.redColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (mitController.selectChannelId.value.isNotEmpty &&
                mitController.channelIndex.value != -1)
              Expanded(
                child: ListView.builder(
                  itemCount: mitController
                          .channelDataModel
                          .value
                          .data?[mitController.channelIndex.value]
                          .milestones
                          ?.length ??
                      0,
                  itemBuilder: (context, index) {
                    var data = mitController
                        .channelDataModel
                        .value
                        .data?[mitController.channelIndex.value]
                        .milestones?[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      color: getRandomColorForIndex(index, [
                        AppColors.orangeColorLight,
                        AppColors.orangeColorDark,
                        AppColors.tealColor,
                      ]),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: IntrinsicHeight(
                        // Add this to ensure proper height constraints
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          // Change this to stretch
                          children: [
                            // Left section: Task text details
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppText(
                                      text: 'Task ${index + 1}',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.white,
                                    ),
                                    const SizedBox(height: 8),
                                    GestureDetector(
                                      onTap: () async =>
                                          await launchURL(data?.link ?? ''),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        // Ensure text is aligned properly
                                        children: [
                                          AppText(
                                            text: '${data?.title} ',
                                            // Title part
                                            fontSize: 14,
                                            color: AppColors.white,
                                            // Title text color
                                            fontWeight: FontWeight.w600,
                                            softWrap:
                                                true, // Allow text to wrap
                                          ),
                                          const AppText(
                                            text: 'link',
                                            // Link part
                                            fontSize: 14,
                                            color: Colors.blue,
                                            // Link text color
                                            fontWeight: FontWeight.w600,
                                            decoration: TextDecoration
                                                .underline, // Underline the link
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Wrap(
                                      children: List.generate(
                                        data?.milestoneoptions?.length ?? 0,
                                        (optionIndex) {
                                          return selectOptionRadio(
                                            title: data
                                                    ?.milestoneoptions?[
                                                        optionIndex]
                                                    .option ??
                                                '-',
                                            onTap: () {
                                              mitController.answerList[index]
                                                  .value = (data
                                                          ?.milestoneoptions?[
                                                              optionIndex]
                                                          .id ??
                                                      0)
                                                  .toString();
                                              Get.forceAppUpdate();
                                            },
                                            isSelected: RxBool(
                                              mitController.answerList[index]
                                                      .value ==
                                                  data
                                                      ?.milestoneoptions?[
                                                          optionIndex]
                                                      .id
                                                      .toString(),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Right section: Image upload button
                            takeAPhotoRow(
                              data: data,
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
                              clearFile: () {
                                mitController.argDataList[index].clear();
                                Get.forceAppUpdate();
                              },
                              noFileChosenOnTap: () {
                                if (mitController
                                    .argDataList[index].isNotEmpty) {
                                  Get.dialog(
                                    FullScreenImageViewer(
                                      imageUrl: mitController.argDataList[index]
                                              [0] ??
                                          '',
                                    ),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: mitController.isSubmitLoading.value
                  ? () {}
                  : () async {
                      if (mitController.outletNameCon.text.trim().isEmpty) {
                        AppSnackBar.showSnackBar(
                          title: 'Error',
                          message: 'Please add outlet name',
                        );
                      } else if (
                          // Check if value contains only alphanumeric characters and spaces
                          !RegExp(r'^[a-zA-Z0-9\s]+$')
                              .hasMatch(mitController.outletNameCon.text)) {
                        AppSnackBar.showSnackBar(
                          title: 'Error',
                          message:
                              'Only letters, numbers, and spaces are allowed',
                        );
                      } else if (mitController.selectChannel.value.isEmpty ||
                          mitController.selectChannelId.value.isEmpty) {
                        AppSnackBar.showSnackBar(
                          title: 'Error',
                          message: 'Please select channel',
                        );
                      } else {
                        bool answerListValidation = mitController.answerList
                            .any((item) => item.isNotEmpty);
                        bool imageListValidation = mitController.argDataList
                            .any((item) => item.isNotEmpty);
                        bool mismatchedAnswerImage = false;

                        int maxLength = mitController.answerList.length;
                        if (mitController.argDataList.length > maxLength) {
                          maxLength = mitController.argDataList.length;
                        }

                        for (int i = 0; i < maxLength; i++) {
                          bool hasAnswer =
                              i < mitController.answerList.length &&
                                  mitController.answerList[i].isNotEmpty;
                          bool hasImage =
                              i < mitController.argDataList.length &&
                                  mitController.argDataList[i].isNotEmpty;

                          // If there is an answer without an image or vice versa
                          if ((hasAnswer && !hasImage) ||
                              (!hasAnswer && hasImage)) {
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
                            message:
                                'You must click an image for the task you answered',
                          );
                        } else {
                          mitController.imageSelected.value = '';
                          selectCoverImage(widget.isEdit);
                        }
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redGradient1,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Obx(
                () => AppText(
                  text: mitController.isSubmitLoading.value
                      ? 'Loading...'
                      : "Mark as complete",
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget takeAPhotoRow({
    void Function()? takeAPhotoOnTap,
    void Function()? noFileChosenOnTap,
    void Function()? clearFile,
    required RxList<String> argData,
    required Milestone? data,
  }) {
    return Expanded(
      flex: 1,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              color: Colors.grey.shade200,
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              child: argData.isNotEmpty
                  ? (argData.length == 1
                      ? MyRippleEffectWidget(
                          onTap: () {
                            Get.dialog(
                              FullScreenImageViewer(
                                imageUrl: argData[0],
                              ),
                            );
                          },
                          child: squareFileImage(
                            imageUrl: argData.first,
                          ),
                        )
                      : Column(
                          children: List.generate(
                            2,
                            (index) => Expanded(
                              child: Stack(
                                children: [
                                  MyRippleEffectWidget(
                                    onTap: () {
                                      Get.dialog(
                                        FullScreenImageViewer(
                                          imageUrl: argData[index],
                                        ),
                                      );
                                    },
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: squareFileImage(
                                        imageUrl: argData[index],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 4,
                                    right: 4,
                                    child: GestureDetector(
                                      onTap: () {
                                        argData.removeAt(index);
                                        Get.forceAppUpdate();
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.black.withOpacity(0.5),
                                        ),
                                        padding: const EdgeInsets.all(4),
                                        child: const Icon(
                                          Icons.close,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ))
                  : MyRippleEffectWidget(
                      onTap: takeAPhotoOnTap,
                      child: Stack(
                        children: [
                          SizedBox(
                            width: double.infinity,
                            height: double.infinity,
                            child: squareNetworkCacheImgWidget(
                              imageUrl: data?.image ?? '',
                              fit: BoxFit.cover,
                              errorWidget: (p0, p1, p2) => squareFileImage(
                                imageUrl: data?.image ?? '',
                                radius: 8,
                              ),
                            ),
                          ),
                          Center(
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.blackTF.withOpacity(0.5),
                              ),
                              width: double.infinity,
                              height: double.infinity,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 5.0, vertical: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.camera_alt,
                                      color: AppColors.white,
                                    ),
                                    AppText(
                                      text: AppString.takeAPhoto,
                                      color: AppColors.white,
                                      textAlign: TextAlign.center,
                                      fontSize: 13.dp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
            ),
          ),
          if (argData.length == 1)
            Positioned(
              top: 4,
              right: 8,
              child: GestureDetector(
                onTap: () {
                  argData.removeAt(0);
                  Get.forceAppUpdate();
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black
                        .withOpacity(0.5), // Background for contrast
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          if (argData.length == 1)
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: MyRippleEffectWidget(
                  onTap: takeAPhotoOnTap,
                  child: Container(
                    decoration: BoxDecoration(
                        color: AppColors.blackTF.withOpacity(0.5)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5.0, vertical: 5),
                      child: AppText(
                        text: AppString.takeAPhoto,
                        color: AppColors.white,
                        textAlign: TextAlign.center,
                        fontSize: 13.dp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            )
        ],
      ),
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
                  color: isSelected.value
                      ? AppColors.white.withOpacity(0.7)
                      : AppColors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            AppText(
              text: title,
              fontWeight: FontWeight.w500,
              fontSize: 15.dp,
              color: AppColors.white,
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}

//
// class Task {
//   final int id;
//   final String description;
//   final Color color;
//   bool? answer;
//   bool isImageUploaded;
//   String? imagePath;
//
//   Task(
//       {required this.id,
//       required this.description,
//       required this.color,
//       this.answer,
//       this.isImageUploaded = false,
//       this.imagePath});
// }
//
// class TaskCard extends StatelessWidget {
//   final Task task;
//   final ValueChanged<bool?> onAnswerChanged;
//   final ValueChanged<String> onImageUploaded;
//
//   const TaskCard({
//     super.key,
//     required this.task,
//     required this.onAnswerChanged,
//     required this.onImageUploaded,
//   });
//
//   Future<void> _takePhoto(BuildContext context) async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: ImageSource.camera);
//
//     if (pickedFile != null) {
//       onImageUploaded(pickedFile.path);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       color: task.color,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: IntrinsicHeight(
//         // Add this to ensure proper height constraints
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           // Change this to stretch
//           children: [
//             // Left section: Task text details
//             Expanded(
//               flex: 2,
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     AppText(
//                       text: "Task ${task.id}",
//                       fontSize: 12,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.white,
//                     ),
//                     const SizedBox(height: 8),
//                     AppText(
//                       text: task.description,
//                       fontSize: 14,
//                       color: AppColors.white,
//                       fontWeight: FontWeight.w600,
//                     ),
//                     const SizedBox(height: 16),
//                     Row(
//                       children: [
//                         Radio<bool>(
//                           value: true,
//                           groupValue: task.answer,
//                           onChanged: onAnswerChanged,
//                           activeColor: Colors.white,
//                         ),
//                         AppText(
//                             text: "Yes", color: AppColors.white, fontSize: 16),
//                         Radio<bool>(
//                           value: false,
//                           groupValue: task.answer,
//                           onChanged: onAnswerChanged,
//                           activeColor: Colors.white,
//                         ),
//                         AppText(
//                             text: "No", color: AppColors.white, fontSize: 16),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             // Right section: Image upload button
//             Expanded(
//               flex: 1,
//               child: GestureDetector(
//                 onTap: () => _takePhoto(context),
//                 child: Container(
//                   height: double.infinity, // Add this to fill available height
//                   decoration: BoxDecoration(
//                     borderRadius: const BorderRadius.only(
//                       topRight: Radius.circular(16),
//                       bottomRight: Radius.circular(16),
//                     ),
//                     image: task.imagePath != null
//                         ? DecorationImage(
//                             image: FileImage(File(task.imagePath!)),
//                             fit: BoxFit.cover,
//                           )
//                         : const DecorationImage(
//                             image: AssetImage(IconsAsset.imagePlaceholder),
//                             fit: BoxFit.cover,
//                           ),
//                     color: Colors.black.withOpacity(0.2),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
