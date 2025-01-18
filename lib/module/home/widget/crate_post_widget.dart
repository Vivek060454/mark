import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../widgets/custom_textfield.dart';
import '../controller/home_controller.dart';

class CreatePostBottomSheet extends StatefulWidget {
   CreatePostBottomSheet({super.key});

  @override
  State<CreatePostBottomSheet> createState() => _CreatePostBottomSheetState();
}

class _CreatePostBottomSheetState extends State<CreatePostBottomSheet> {
  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Padding(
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
            mainAxisSize: MainAxisSize.min,
            children: [
               AppText(text:
                'Create Post',
              fontSize: 18.dp, fontWeight: FontWeight.bold),

               SizedBox(height: 16.dp),
              CustomTextField(
                maxLine: 3,
                contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                hintText: 'Caption',
                controller: homeController.caption,
              ),

               SizedBox(height: 16.dp),
              Row(
                children: [
                  MyRippleEffectWidget(
                    onTap: homeController.pickMedia,
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor1,
                        borderRadius: BorderRadius.circular(8)
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.image,color: AppColors.white,),
                          SizedBox(
                            width: 6.dp,
                          ),
                          AppText(text: 'Add Media',color: AppColors.white,),
                        ],
                      ),
                    ),
                  ),

                   SizedBox(width: 16.dp),
                  if (homeController.isLoadingPost.value)
                    const CircularProgressIndicator(),
                ],
              ),
               SizedBox(height: 16.dp),
              if (homeController.mediaFiles.isNotEmpty)
                SizedBox(
                  height: 100.dp,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: homeController.mediaFiles.length,
                    itemBuilder: (context, index) {
                      final mediaFile = homeController.mediaFiles[index];
                      final filePath = mediaFile.path;
                      final fileExtension = filePath.split('.').last.toLowerCase();

                      // Check if the media is still loading
                      bool isLoading = homeController.loadingFiles[index];

                      return Stack(
                        children: [
                          if (isLoading)
                            const Center(
                              child: CircularProgressIndicator(),
                            ),
                          if (!isLoading)
                            if (fileExtension == 'png' ||
                                fileExtension == 'jpg' ||
                                fileExtension == 'jpeg' ||
                                fileExtension == 'svg')
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.file(
                                  File(filePath),
                                  fit: BoxFit.cover,
                                  width: 100.dp,
                                  height: 100,
                                ),
                              )
                            // Check if the file is a video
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
                            // Check if the file is an audio file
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
                                Container(), // For other unknown file types
                          Positioned(
                            top: 4,
                            right: 4,
                            child: InkWell(
                              onTap: () => homeController.removeMedia(index),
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


              SizedBox(height: 16.dp),
              MyRippleEffectWidget(
                onTap:  homeController.isLoadingPost.value
                    ? null
                    : homeController.postContentController,
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: AppColors.primaryColor1,
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: AppText(text: 'Post',color: AppColors.white,),
                ),
              ),



            ],
          ),
        ),
      ),
    );
  }
}
