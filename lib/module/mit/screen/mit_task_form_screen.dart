import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/launc_url.dart';
import 'package:mark_app/widgets/app_text.dart';

import '../../../model/channel_data_model.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/full_screen_image_view.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';
import '../../camera_module/screen/face_detect_camera_screen.dart';

class TaskFormScreen extends StatefulWidget {
  const TaskFormScreen({super.key});

  @override
  TaskFormScreenState createState() => TaskFormScreenState();
}

class TaskFormScreenState extends State<TaskFormScreen> {
  final MitController mitController = Get.find();

  // List<Task> tasks = [
  //   Task(
  //       id: 1,
  //       description:
  //           "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
  //       color: AppColors.orangeColorLight),
  //   Task(
  //       id: 2,
  //       description: "Lorem ipsum dolor sit amet, consectetur adipi",
  //       color: AppColors.orangeColorDark),
  //   Task(
  //       id: 3,
  //       description:
  //           "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor",
  //       color: AppColors.tealColor),
  // ];

  // bool isValid = false;

  // void validateForm() {
  //   setState(() {
  //     isValid =
  //         tasks.any((task) => task.isImageUploaded && task.answer != null);
  //   });
  // }

  // void onSubmit() {
  //   if (!isValid) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //           content: Text(
  //               "Please upload an image and select Yes/No for at least one task.")),
  //     );
  //     return;
  //   }
  //
  //   // Proceed with submission logic
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(content: Text("Form submitted successfully!")),
  //   );
  // }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mitController.clearCons();
      mitController.fetchOutlets();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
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
                child: const Icon(Icons.person),
                // Replace with actual image asset
                radius: 20,
              ),
            ),
          ],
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
                Image.asset(
                  'assets/icons/edit.png',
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
                  "total ${mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?.length} tasks",
                  style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: AppColors.redColor),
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
                      color: _getRandomColorForIndex(index),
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
                                      onTap: () async => await launchURL('https://www.google.com/'),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,  // Ensure text is aligned properly
                                        children: [
                                          AppText(
                                            text: '${data?.title} ',  // Title part
                                            fontSize: 14,
                                            color: AppColors.white,  // Title text color
                                            fontWeight: FontWeight.w600,
                                            softWrap: true,  // Allow text to wrap
                                          ),
                                          const AppText(
                                            text: 'link',  // Link part
                                            fontSize: 14,
                                            color: Colors.blue,  // Link text color
                                            fontWeight: FontWeight.w600,
                                            decoration: TextDecoration.underline,  // Underline the link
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
                                              print(
                                                  ' mitController.answerList[index].value -- ${mitController.answerList[index].value}');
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

                                    // Row(
                                    //   children: [
                                    //     Radio<bool>(
                                    //       value: true,
                                    //       groupValue: task.answer,
                                    //       onChanged: onAnswerChanged,
                                    //       activeColor: Colors.white,
                                    //     ),
                                    //     AppText(
                                    //         text: "Yes", color: AppColors.white, fontSize: 16),
                                    //     Radio<bool>(
                                    //       value: false,
                                    //       groupValue: task.answer,
                                    //       onChanged: onAnswerChanged,
                                    //       activeColor: Colors.white,
                                    //     ),
                                    //     AppText(
                                    //         text: "No", color: AppColors.white, fontSize: 16),
                                    //   ],
                                    // ),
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
                            // Expanded(
                            //   flex: 1,
                            //   child: GestureDetector(
                            //     onTap: () => _takePhoto(context),
                            //     child: Container(
                            //       height: double.infinity, // Add this to fill available height
                            //       decoration: BoxDecoration(
                            //         borderRadius: const BorderRadius.only(
                            //           topRight: Radius.circular(16),
                            //           bottomRight: Radius.circular(16),
                            //         ),
                            //         image: task.imagePath != null
                            //             ? DecorationImage(
                            //           image: FileImage(File(task.imagePath!)),
                            //           fit: BoxFit.cover,
                            //         )
                            //             : const DecorationImage(
                            //           image: AssetImage(IconsAsset.imagePlaceholder),
                            //           fit: BoxFit.cover,
                            //         ),
                            //         color: Colors.black.withOpacity(0.2),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    );

                    // final task = tasks[index];
                    // return TaskCard(
                    //   task: task,
                    //   onAnswerChanged: (value) {
                    //     setState(() {
                    //       task.answer = value;
                    //       validateForm();
                    //     });
                    //   },
                    //   onImageUploaded: (imagePath) {
                    //     setState(() {
                    //       task.isImageUploaded = true;
                    //       task.imagePath = imagePath;
                    //       validateForm();
                    //     });
                    //   },
                    // );
                  },
                ),
              ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Mark as complete",
                  style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget takeAPhotoRow(
      {void Function()? takeAPhotoOnTap,
      void Function()? noFileChosenOnTap,
      required RxList<String> argData,
      required Milestone? data}) {
    return Expanded(
      flex: 1,
      child: GestureDetector(
        onTap: takeAPhotoOnTap,
        child: Container(
          height: double.infinity, // Add this to fill available height

          child: !mitController.errorInApiCall.value
              ? squareNetworkCacheImgWidget(
                  imageUrl: data?.image ?? '',
                  radius: 8,
                )
              : squareFileImage(
                  imageUrl: data?.image ?? '',
                  radius: 8,
                ),
          color: Colors.black.withOpacity(0.2),
        ),
      ),
    );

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
                  text:
                      argData.isNotEmpty ? '   View File   ' : 'No File Chosen',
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
                  color: isSelected.value
                      ? AppColors.primaryColor1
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

Color _getRandomColorForIndex(int index) {
  // List of predefined colors
  final List<Color> colors = [
    AppColors.orangeColorLight,
    AppColors.orangeColorDark,
    AppColors.tealColor,
  ];

  // Fallback color if the list is empty
  if (colors.isEmpty) {
    return AppColors.grey; // Default fallback color
  }

  // Handle negative indices and ensure within bounds
  final adjustedIndex = (index % colors.length + colors.length) % colors.length;

  return colors[adjustedIndex];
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
