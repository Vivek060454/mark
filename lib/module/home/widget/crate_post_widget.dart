import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/dot_wave.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:video_player/video_player.dart';
import '../../../helper/snackbar_helper.dart';
import '../../../model/post_list_model.dart';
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
                Positioned(

                  bottom: 8,
                  left: 8,
                  child: RichText(
                  text: TextSpan(
                    text: '60 ', // First part of the text
                    style: TextStyle(
                      fontSize: 11.dp,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(
                        text: '/100', // Highlighted text
                        style: TextStyle(
                          fontSize: 11.dp,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),

                    ],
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
  final PostListData? existingPost; // If null, it's a new post. If not, it's an edit.

  const DialogPost({super.key, this.existingPost});

  @override
  State<DialogPost> createState() => _DialogPostState();
}

class _DialogPostState extends State<DialogPost> {
  final HomeController homeController = Get.find();

  @override
  void initState() {
    super.initState();

    if (widget.existingPost != null) {
      homeController.caption.text = widget.existingPost!.caption ?? "";
      homeController.loadExistingMedia(widget.existingPost?.media?.whereType<String>().toList() ?? []);
      homeController.captionLength.value = homeController.caption.text.characters.length;
    }

  }
  @override
  void dispose() {
    // TODO: implement dispose
    homeController.clearFields();
    homeController.captionLength.value=0;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingPost != null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
      child: Obx(() => (homeController.isLoadingPost.value||homeController.isCompressing.value)
          ? SingleChildScrollView(
            child: Center(
                    child: SizedBox(
            // height: 300.dp,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(color: AppColors.primaryColor1),
                SizedBox(height: 8.dp),
                AppText(
                  text: AppString().uploadingYouPost,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.dp,
                  color: AppColors.black1TextColor,
                ),
              ],
            ),
                    ),
                  ),
          )
          : SingleChildScrollView(
            child:  Column(

                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.5,
                  child: AppText(
                    text: isEditing ? AppString().editPost : AppString().newPost,
                    fontWeight: FontWeight.w400,
                    fontSize: 18.dp,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                MyRippleEffectWidget(
                  onTap: () {
                    Get.back();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: const IconWidget(image: IconsAsset.cancel),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.dp),

            // Caption Input
            Stack(
              children: [
                TextField(
                  controller: homeController.caption,
                  maxLines: 5,
                  textInputAction: TextInputAction.newline,
                  onTapOutside: (PointerDownEvent pony) {
                    FocusManager.instance.primaryFocus
                        ?.unfocus();
                  },
                  onChanged: (value) {
                    homeController.captionLength.value = value.characters.length;
                  },
                  maxLength: 100,  // Limits to 100 characters
                  decoration: InputDecoration(
                    hintText: AppString().writeWhatOnYourMind,
                    hintStyle: TextStyle(
                      fontSize: 14.dp,

                      fontWeight: FontWeight.w600,
                    ),
                    fillColor: AppColors.lightShadeGreyColor,
                    filled: true,
                    contentPadding: const EdgeInsets.all(8).copyWith(bottom: 24),
                    border: InputBorder.none,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                      counterText: "",
                    // counterText: "${100 - homeController.caption.text.length}",
                  ),

                  // inputFormatters: [
                  //   LengthLimitingTextInputFormatter(100), // Limit to 100 characters
                  // ],
                  // buildCounter: ( context, {required int currentLength, required int maxLength, required bool isFocused}) {
                  //   return Text(
                  //     '($currentLength/$maxLength)',  // Format character count as (x/100)
                  //     style: TextStyle(
                  //       fontSize: 12,
                  //       color: isFocused ? Colors.blue : Colors.grey,
                  //     ),
                  //   );
                  // },
                ),


                Positioned(

                  bottom: 15,
                  right: 8,
                  child: Obx(()=>RichText(
                    text: TextSpan(
                      text: '${homeController.captionLength}', // First part of the text
                      style: TextStyle(
                          fontSize: 11.dp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primaryColor1
                      ),
                      children: [
                        TextSpan(
                          text: '/100', // Highlighted text
                          style: TextStyle(
                              fontSize: 11.dp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey
                          ),
                        ),

                      ],
                    ),
                  ),)
                )
              ],
            ),
            // Positioned(
            //     bottom: 25,
            //     right: 5,
            //     child: AppText(text: '(${homeController.caption.text.length}/100)'))
            //

            SizedBox(height: 16.dp),

            // Media Picker Button
            MyRippleEffectWidget(
              onTap: () {
                homeController.pickMedia();
              },
              child: Row(
                children: [
                  const IconWidget(image: IconsAsset.media),
                  SizedBox(width: 5.dp),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: AppText(
                      text: AppString().addMedia,
                      fontSize: 12.dp,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.dp),

            // Media Pre view Section
            SizedBox(
              height: 70.dp,
              width: 200.dp,
              child: Obx(() => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: homeController.mediaFiles.length + 1, // +1 for the camera icon
                itemBuilder: (context, index) {
                  if (index == homeController.mediaFiles.length) {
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
                      ),
                    );
                  }

                  final mediaFile = homeController.mediaFiles[index];
                  final filePath = mediaFile.path;
                  final fileExtension = filePath.split('.').last.toLowerCase();
                  final bool isRemote = filePath.startsWith('http');

                  return Stack(
                    children: [

                      if (['png', 'jpg', 'jpeg', 'svg'].contains(fileExtension))
                        Container(
                          margin: const EdgeInsets.all(8.0),
                          width: 60,
                          color: Colors.grey,
                          height: 60,
                          child: isRemote?Image.network(filePath, fit: BoxFit.fill, width: 60, height: 60): Image.file(
                            File(filePath),
                            fit: BoxFit.fill,
                            width: 60,
                            height: 60,
                          ),
                        )
                      else if (['mp4', 'mkv', 'webm','mov'].contains(fileExtension))
                  VideoThumbnailWidget(videoPath: filePath)
                        // Container(
                        //   margin: const EdgeInsets.all(8.0),
                        //   width: 60.dp,
                        //   height: 60.dp,
                        //   color: Colors.grey,
                        //   child: const Center(
                        //     child: Icon(Icons.video_library, color: Colors.white),
                        //   ),
                        // )
                      else if (['mp3', 'wav', 'aac'].contains(fileExtension))
                          Container(
                            margin: const EdgeInsets.all(8.0),
                            width: 60,
                            height: 60,
                            color: Colors.grey,
                            child: const Center(child: Icon(Icons.headset, color: Colors.white)),
                          ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: InkWell(
                          onTap: () {
                            homeController.removeMedia(File(filePath));
                          },
                          child: const Icon(Icons.close, color: Colors.red),
                        ),
                      ),
                    ],
                  );
                },
              )),
            ),
                    SizedBox(
                      height: 70.dp,
                      width: 200.dp,
                      child: Obx(() => ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: homeController.mediaFiles.length + 1, // +1 for the camera icon
                        itemBuilder: (context, index) {
                          // if (index == homeController.mediaFiles.length) {
                          //   return GestureDetector(
                          //     onTap: () {
                          //       homeController.chooseMediaSource(context);
                          //     },
                          //     child: Padding(
                          //       padding: const EdgeInsets.symmetric(horizontal: 9),
                          //       child: IconWidget(
                          //         backgroundColor: AppColors.white,
                          //         image: IconsAsset.camera1,
                          //         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          //         borderRadius: 6,
                          //         borderColor: Border.all(color: AppColors.outlineColor),
                          //       ),
                          //     ),
                          //   );
                          // }
                          //
                          final mediaFile = homeController.mediaFiles[index];
                          final filePath = mediaFile.path;
                          // final fileExtension = filePath.split('.').last.toLowerCase();
                          // final bool isRemote = filePath.startsWith('http');
                          //
                          // return Stack(
                          //   children: [
                          //
                          //     if (['png', 'jpg', 'jpeg', 'svg'].contains(fileExtension))
                          //       Container(
                          //         margin: const EdgeInsets.all(8.0),
                          //         width: 60,
                          //         color: Colors.grey,
                          //         height: 60,
                          //         child: isRemote?Image.network(filePath, fit: BoxFit.fill, width: 60, height: 60): Image.file(
                          //           File(filePath),
                          //           fit: BoxFit.fill,
                          //           width: 60,
                          //           height: 60,
                          //         ),
                          //       )
                          //     else if (['mp4', 'mkv', 'webm'].contains(fileExtension))
                          //       VideoThumbnailWidget(videoPath: filePath)
                          //     // Container(
                          //     //   margin: const EdgeInsets.all(8.0),
                          //     //   width: 60.dp,
                          //     //   height: 60.dp,
                          //     //   color: Colors.grey,
                          //     //   child: const Center(
                          //     //     child: Icon(Icons.video_library, color: Colors.white),
                          //     //   ),
                          //     // )
                          //     else if (['mp3', 'wav', 'aac'].contains(fileExtension))
                          //         Container(
                          //           margin: const EdgeInsets.all(8.0),
                          //           width: 60,
                          //           height: 60,
                          //           color: Colors.grey,
                          //           child: const Center(child: Icon(Icons.headset, color: Colors.white)),
                          //         ),
                          //     Positioned(
                          //       top: 4,
                          //       right: 4,
                          //       child: InkWell(
                          //         onTap: () {
                          //           homeController.removeMedia(File(filePath));
                          //         },
                          //         child: const Icon(Icons.close, color: Colors.red),
                          //       ),
                          //     ),
                          //   ],
                          // );
                          return Text(filePath.toString());
                        },
                      )),
                    ),

                    SizedBox(height: 16.dp),

            // Share / Update Button
            Center(
              child: Container(
                width: 300,
                alignment: Alignment.center,
                child: MyRippleEffectWidget(
                  onTap: homeController.isLoadingMedia.value || homeController.isCompressing.value
                      ? null
                      : () async {

                    if (homeController.caption.text.isEmpty && homeController.mediaFiles.isEmpty) {
                      AppSnackBar.showSnackBar(
                        title: AppString().noMediaSelected,
                        message: AppString().pleaseSelectMediaBeforeSharing,
                        backgroundColor: AppColors.red,
                      );

                    } else {

                      if (isEditing) {
                        // await homeController.scheduleBackgroundUpload(false, widget.existingPost?.id);

                        await homeController.compressAndProceed(isEditing,widget.existingPost!.id);
                      } else {
                        // await homeController.scheduleBackgroundUpload(true,0);

                        await homeController.compressAndProceed(isEditing,0);
                      }
                    }
                  },
                  child: Column
                    (
                      mainAxisSize: MainAxisSize.min, // Ensures it takes minimal space
                      crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (homeController.isLoadingMedia.value)
                        const CircularProgressIndicator(), // Show loader while loading media

                      // if (homeController.isCompressing.value)
                      //   Row(
                      //     mainAxisAlignment: MainAxisAlignment.center,
                      //     children: [
                      //       AppText(
                      //           text: " ${homeController.compressionProgress.value.toStringAsFixed(0)}%",
                      //           color: Colors.black,
                      //           fontSize: 14.dp),
                      //       const WaveDots(
                      //         color: AppColors.primaryColor1,
                      //       )
                      //     ],
                      //   ),
                      Container(
                        width: 200,
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color:
                          // homeController.mediaFiles.isNotEmpty ?
                          AppColors.primaryColor1 ,
                                // :
                          // AppColors.containerGreyColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Spacer(),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.2,
                              child: Center(
                                child: AppText(
                                  text: isEditing ? AppString().update : AppString().share,
                                  fontSize: 14.dp,
                                  fontWeight: FontWeight.w400,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  color:
                                  // homeController.mediaFiles.isNotEmpty ?
                                  AppColors.white,
                                      // : AppColors.containerShadesColor,
                                ),
                              ),
                            ),
                            const Spacer(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
                  ],
                ),
          )),
    );
  }

}

class VideoThumbnailWidget extends StatefulWidget {
  final String videoPath;

  const VideoThumbnailWidget({super.key, required this.videoPath});

  @override
  _VideoThumbnailWidgetState createState() => _VideoThumbnailWidgetState();
}

class _VideoThumbnailWidgetState extends State<VideoThumbnailWidget> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  void _initializeVideo() async {
    _controller = VideoPlayerController.file(File(widget.videoPath))
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _isInitialized
        ? Stack(
      children: [
        Container(
          margin: const EdgeInsets.all(8.0),
          width: 60,
          color: Colors.grey,
          height: 60,
          child: VideoPlayer(_controller),
        ),
        // Positioned(
        //   top: 4,
        //   right: 4,
        //   child: InkWell(
        //     onTap: () {
        //       // homeController.removeMedia(File(widget.videoPath));
        //     },
        //     child: const Icon(Icons.close, color: Colors.red),
        //   ),
        // ),
        // Positioned(
        //   bottom: 10,
        //   left: 10,
        //   child: const Icon(Icons.play_circle_filled, color: Colors.white, size: 30),
        // ),
      ],
    )
        : Container(
      width: 60.dp,
      height: 60.dp,
      color: Colors.grey,
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}


