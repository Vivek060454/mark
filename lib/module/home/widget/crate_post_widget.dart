import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/dot_wave.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../utils/assets.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/icon_widget.dart';
import '../controller/home_controller.dart';

class CreatePostBottomSheet extends StatefulWidget {
  const CreatePostBottomSheet({super.key});

  @override
  State<CreatePostBottomSheet> createState() => _CreatePostBottomSheetState();
}

class _CreatePostBottomSheetState extends State<CreatePostBottomSheet> {
  final HomeController homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: AppColors.white,
        title: AppText(
            text: 'New post', fontSize: 18.dp, fontWeight: FontWeight.w400),
        leading: MyRippleEffectWidget(
          onTap: () {
            homeController.clearFields();
            Get.back();},
          child: IconWidget(
            padding: const EdgeInsets.all(19),
            image: IconsAsset.cancel,
            height: 14.dp,
            width: 14.dp,
          ),
        ),
        actions: [
          MyRippleEffectWidget(
            onTap: () {
              Get.back();
            },
            child: Padding(
              padding: const EdgeInsets.all(13.0),
              child: AppText(
                text: 'Edit',
                fontWeight: FontWeight.w600,
                fontSize: 16.dp,
                color: AppColors.primaryColor1,
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Obx(
          () => SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisSize: MainAxisSize.min,
              children: [
                if (homeController.mediaFiles.isNotEmpty)
                  SizedBox(
                    height: 100.dp,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: homeController.mediaFiles.length,
                      itemBuilder: (context, listViewIndex) {
                        final mediaFile = homeController.mediaFiles[listViewIndex];
                        final filePath = mediaFile.path;
                        final fileExtension = filePath.split('.').last.toLowerCase();

                        return Stack(
                          children: [
                            if (fileExtension == 'png' ||
                                fileExtension == 'jpg' ||
                                fileExtension == 'jpeg' ||
                                fileExtension == 'svg')
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.file(
                                  File(filePath),
                                  fit: BoxFit.fill,
                                  width: 100.dp,
                                  height: 100.dp,
                                ),
                              )
                            else if (fileExtension == 'mp4' ||
                                fileExtension == 'mkv' ||
                                fileExtension == 'webm')
                              Container(
                                width: 100.dp,
                                height: 100.dp,
                                color: Colors.grey,
                                child: const Center(
                                  child: Icon(Icons.video_library, color: Colors.white),
                                ),
                              )
                            else if (fileExtension == 'mp3' ||
                                  fileExtension == 'wav' ||
                                  fileExtension == 'aac')
                                Container(
                                  width: 100.dp,
                                  height: 100.dp,
                                  color: Colors.grey,
                                  child: const Center(
                                    child: Icon(Icons.headset, color: Colors.white),
                                  ),
                                )
                              else
                                Container(),
                            // Remove icon
                            Positioned(
                              top: 4,
                              right: 4,
                              child: InkWell(
                                onTap: () {
                                  final selectedFile = File(homeController.mediaFiles[listViewIndex].path);

                                  final galleryIndex = homeController.selectedMediaIndices.toList()[listViewIndex];

                                  homeController.removeMedia(galleryIndex, selectedFile); // Remove based on gallery index
                                  log('Removed media at index: $galleryIndex');
                                },
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),


                //  AppText(text:
                //   'Create Post',
                // fontSize: 18.dp, fontWeight: FontWeight.bold),

                SizedBox(height: 16.dp),

                TextField(
                  controller: homeController.caption,
                  decoration: InputDecoration(
                    hintText: 'Write what’s on your mind',
                    hintStyle: TextStyle(
                        fontSize: 16.dp,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppString.fontFamilyName),
                    fillColor: AppColors.white,
                    filled: true,
                    prefixIcon: const IconWidget(
                      image: IconsAsset.write,
                      padding: EdgeInsets.all(13),
                    ),
                    contentPadding: const EdgeInsets.only(top: 2),
                    border: InputBorder.none,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                Container(
                  height: 2, // Set the height of the line (adjustable)
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primaryColor1,
                        AppColors.secondaryColor,
                        AppColors.dashboardColor,
                        AppColors.connectColor,
                      ], // Gradient colors
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),

                SizedBox(height: 16.dp),
                // Row(
                //   children: [
                //     MyRippleEffectWidget(
                //       onTap: homeController.pickMedia,
                //       child: Container(
                //         padding: EdgeInsets.all(8),
                //         decoration: BoxDecoration(
                //           color: AppColors.primaryColor1,
                //           borderRadius: BorderRadius.circular(8)
                //         ),
                //         child: Row(
                //           children: [
                //             Icon(Icons.image,color: AppColors.white,),
                //             SizedBox(
                //               width: 6.dp,
                //             ),
                //             AppText(text: 'Add Media',color: AppColors.white,),
                //           ],
                //         ),
                //       ),
                //     ),
                //
                //      SizedBox(width: 16.dp),
                //     if (homeController.isLoadingPost.value)
                //       const CircularProgressIndicator(),
                //   ],
                // ),
                SizedBox(height: 16.dp),

                SizedBox(height: 16.dp),
                Center(
                  child: MyRippleEffectWidget(
                    onTap: homeController.isLoadingPost.value
                        ? null
                        : () {
                      homeController.postContentController();
                            // if (homeController
                            //     .selectedMediaIndices.isNotEmpty) {
                            //   homeController.postContentController();
                            // } else {
                            //
                            //
                            // }
                          },
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 26, vertical: 8),
                      decoration: BoxDecoration(
                          color: AppColors.primaryColor1,
                          borderRadius: BorderRadius.circular(8)),
                      child:  homeController.isLoadingPost.value?WaveDots(color: AppColors.white,):AppText(
                        text: 'Share',
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
