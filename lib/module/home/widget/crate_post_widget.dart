import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/dot_wave.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../helper/snackbar_helper.dart';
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
        title: AppText(text: AppString().newPost, fontSize: 18.dp, fontWeight: FontWeight.w400),
        leading: MyRippleEffectWidget(
          onTap: () {
            homeController.clearFields();
            Get.back();
          },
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
                text: AppString().edit,
                fontWeight: FontWeight.w600,
                fontSize: 16.dp,
                color: AppColors.primaryColor1,
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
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
                            else if (fileExtension == 'mp4' || fileExtension == 'mkv' || fileExtension == 'webm')
                              Container(
                                width: 100.dp,
                                height: 100.dp,
                                color: Colors.grey,
                                child: const Center(
                                  child: Icon(Icons.video_library, color: Colors.white),
                                ),
                              )
                            else if (fileExtension == 'mp3' || fileExtension == 'wav' || fileExtension == 'aac')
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
                            // Positioned(
                            //   top: 4,
                            //   right: 4,
                            //   child: InkWell(
                            //     onTap: () {
                            //       final selectedFile = File(homeController.mediaFiles[listViewIndex].path);
                            //
                            //       final galleryIndex = homeController.selectedMediaIndices.toList()[listViewIndex];
                            //
                            //       homeController.removeMedia(galleryIndex, selectedFile); // Remove based on gallery index
                            //       log('Removed media at index: $galleryIndex');
                            //     },
                            //     child: const Icon(
                            //       Icons.close,
                            //       color: Colors.red,
                            //     ),
                            //   ),
                            // ),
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
                    hintText: AppString().writeWhatOnYourMind,
                    hintStyle:
                        TextStyle(fontSize: 16.dp, fontWeight: FontWeight.w400, fontFamily: AppString.fontFamilyName),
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
                            if (homeController.mediaFiles.isNotEmpty) {
                              homeController.postContentController();
                            } else {}
                          },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 8),
                      decoration: BoxDecoration(color: AppColors.primaryColor1, borderRadius: BorderRadius.circular(8)),
                      child: homeController.isLoadingPost.value
                          ? WaveDots(
                              color: AppColors.white,
                            )
                          : AppText(
                              text: AppString().share,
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

class DialogPost extends StatefulWidget {
  const DialogPost({super.key});

  @override
  State<DialogPost> createState() => _DialogPostState();
}

class _DialogPostState extends State<DialogPost> {
  final HomeController homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() => homeController.isLoadingPost.value
        ? Center(
            child: SizedBox(
            height: 300.dp,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(
                  color: AppColors.primaryColor1,
                ),
                SizedBox(
                  height: 8.dp,
                ),
                AppText(
                  text: '${AppString().pleaseWait}\n${AppString().yourPostIsBeenSharing}',
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.dp,
                  color: AppColors.black1TextColor,
                )
              ],
            ),
          ))
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    text: AppString().newPost,
                    fontWeight: FontWeight.w400,
                    fontSize: 18.dp,
                  ),
                  MyRippleEffectWidget(
                      onTap: () {
                        Get.back();
                      },
                      child: const IconWidget(image: IconsAsset.cancel))
                ],
              ),
              SizedBox(height: 16.dp),
              Stack(
                children: [
                  TextField(
                    controller: homeController.caption,
                    maxLines: 5,
                    maxLength: 100,
                    // onChanged: (val){
                    //   val = homeController.caption.text;
                    // },
                    decoration: InputDecoration(
                      hintText: AppString().writeWhatOnYourMind,
                      hintStyle: TextStyle(
                        fontSize: 14.dp,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppString.fontFamilyName,
                      ),
                      fillColor: AppColors.lightShadeGreyColor,
                      filled: true,
                      contentPadding: const EdgeInsets.all(8).copyWith(bottom: 24), // Adjust padding for space
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      counterText: "", // Hide default counter
                    ),
                  ),
                  /// un comment to show length
                  // Positioned(
                  //   bottom: 4,
                  //   right: 8,
                  //   child:  Text(
                  //     "${homeController.caption.text.length}/100",
                  //     style: TextStyle(fontSize: 12, color: Colors.grey),
                  //   ),
                  // ),
                ],
              ),
              SizedBox(height: 16.dp),
              MyRippleEffectWidget(
                onTap: () {
                  homeController.pickMedia();
                },
                child: Row(
                  children: [
                    const IconWidget(image: IconsAsset.media),
                    SizedBox(
                      width: 5.dp,
                    ),
                    AppText(
                      text: AppString().addMedia,
                      fontSize: 12.dp,
                      fontWeight: FontWeight.w600,
                    )
                  ],
                ),
              ),
              SizedBox(height: 16.dp),
              // if (homeController.mediaFiles.isNotEmpty)
                SizedBox(
                  height: 70.dp,
                  width: 200.dp,
                  child: Obx(() => ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: homeController.mediaFiles.length + 1, // +1 for the camera icon
                        itemBuilder: (context, listViewIndex) {
                          // Check if it's the last index (camera icon)
                          if (listViewIndex == homeController.mediaFiles.length) {
                            return GestureDetector(
                                onTap: () {
                                  homeController.chooseMediaSource(context);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 9),
                                  child: IconWidget(
                                    backgroundColor: AppColors.white,
                                    image: IconsAsset.camera1,
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                    borderRadius: 6,
                                    borderColor: Border.all(color: AppColors.outlineColor),
                                  ),
                                ));
                          }

                          // For media files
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
                                    width: 60.dp,
                                    height: 60.dp,
                                  ),
                                )
                              else if (fileExtension == 'mp4' || fileExtension == 'mkv' || fileExtension == 'webm')
                                Container(
                                  margin: const EdgeInsets.all(8.0),
                                  width: 60.dp,
                                  height: 60.dp,
                                  color: Colors.grey,
                                  child: const Center(
                                    child: Icon(Icons.video_library, color: Colors.white),
                                  ),
                                )
                              else if (fileExtension == 'mp3' || fileExtension == 'wav' || fileExtension == 'aac')
                                Container(
                                  margin: const EdgeInsets.all(8.0),
                                  width: 60.dp,
                                  height: 60.dp,
                                  color: Colors.grey,
                                  child: const Center(
                                    child: Icon(Icons.headset, color: Colors.white),
                                  ),
                                )
                              else
                                Container(),
                              Positioned(
                                top: 4,
                                right: 4,
                                child: InkWell(
                                  onTap: () {
                                    final selectedFile = File(homeController.mediaFiles[listViewIndex].path);

                                    homeController.removeMedia(selectedFile);
                                    // Remove file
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
                      )),
                ),
              // else
              //   Container(),
              SizedBox(height: 16.dp),
              Center(
                child: Container(
                  width: 300,
                  alignment: Alignment.center,
                  child: MyRippleEffectWidget(
                    onTap: homeController.isCompressing.value
                        ? null
                        : () async {
                            if (homeController.mediaFiles.isNotEmpty) {
                              await homeController.compressAndProceed();
                            } else {
                              AppSnackBar.showSnackBar(
                                title: AppString().noMediaSelected,
                                message: AppString().pleaseSelectMediaBeforeSharing,
                                backgroundColor: AppColors.red,
                              );
                            }
                          },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center, // Center elements vertically
                      crossAxisAlignment: CrossAxisAlignment.center, // Center elements horizontally
                      children: [
                        if (homeController.isCompressing.value)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppText(
                                text: " ${homeController.compressionProgress.value.toStringAsFixed(0)}%",
                                color: Colors.black,
                                fontSize: 14.dp,
                              ),
                              const WaveDots(
                                color: AppColors.primaryColor1,
                              ),
                            ],
                          ),
                        Container(
                          width: 200,
                          height: 40,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: homeController.mediaFiles.isNotEmpty
                                ? AppColors.primaryColor1
                                : AppColors.containerGreyColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min, // Wrap the content tightly
                            children: [
                              const Spacer(),
                              AppText(
                                text: AppString().share,
                                fontSize: 14.dp,
                                fontWeight: FontWeight.w400,
                                color: homeController.mediaFiles.isNotEmpty
                                    ? AppColors.white
                                    : AppColors.containerShadesColor,
                              ),
                              SizedBox(width: 6.dp),
                              homeController.isCompressing.value
                                  ? SizedBox(
                                      height: 12.dp,
                                      width: 12.dp,
                                      child: CircularProgressIndicator(
                                        value: homeController.compressionProgress.value / 100,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Container(),
                              const Spacer(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ));
  }
}
