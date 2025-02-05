import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/module/home/controller/home_controller.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/dot_wave.dart';
import 'package:photo_manager/photo_manager.dart';
import '../../helper/snackbar_helper.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../widgets/app_text.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/ripple_effect_widget.dart';

class PostGalleryScreen extends StatefulWidget {
  const PostGalleryScreen({super.key});

  @override
  State<PostGalleryScreen> createState() => _PostGalleryScreenState();
}

class _PostGalleryScreenState extends State<PostGalleryScreen> {
  final HomeController controller = Get.find();

  @override
  void initState() {
    controller.fetchGalleryMedia();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          backgroundColor: AppColors.white,
          title: AppText(
              text: AppString.newPost, fontSize: 18.dp, fontWeight: FontWeight.w400),
          leading: MyRippleEffectWidget(
            onTap: () => Get.back(),
            child: IconWidget(
              padding: const EdgeInsets.all(19),
              image: IconsAsset.cancel,
              height: 14.dp,
              width: 14.dp,
            ),
          ),
        ),
        body: Obx(() => Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                          text: AppString().gallery,
                          fontSize: 14.dp,
                          fontWeight: FontWeight.w400),
                      MyRippleEffectWidget(
                        onTap: controller.isCompressing.value
                            ? null
                            : () async {
                                if (controller
                                    .selectedMediaIndices.isNotEmpty) {
                                  await controller.compressAndProceed();
                                } else {
                                  AppSnackBar.showSnackBar(
                                    title: AppString.noMediaSelected,
                                    message:AppString.pleaseSelectMediaBeforeSharing,

                                    backgroundColor: AppColors.red,
                                  );
                                }
                              },
                        child: Column(
                          children: [
                            if (controller.isCompressing.value)
                              Row(
                                children: [
                                  AppText(
                                      text:
                                          " ${controller.compressionProgress.value.toStringAsFixed(0)}%",
                                      color: Colors.black,
                                      fontSize: 14.dp),
                                  const WaveDots(
                                    color: AppColors.primaryColor1,
                                  )
                                ],
                              ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                  color:
                                      controller.selectedMediaIndices.isNotEmpty
                                          ? AppColors.primaryColor1
                                          : AppColors.boxShadeGreyColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Row(
                                children: [
                                  AppText(
                                    text: AppString.select,
                                    fontSize: 14.dp,
                                    fontWeight: FontWeight.w400,
                                    color: controller
                                            .selectedMediaIndices.isNotEmpty
                                        ? AppColors.white
                                        : AppColors.black,
                                  ),
                                  SizedBox(width: 6.dp),
                                  controller.isCompressing.value
                                      ? SizedBox(
                                          height: 12.dp,
                                          width: 12.dp,
                                          child: CircularProgressIndicator(
                                            value: controller
                                                    .compressionProgress.value /
                                                100,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : IconWidget(
                                          image: IconsAsset.check,
                                          imageColor: controller
                                                  .selectedMediaIndices
                                                  .isNotEmpty
                                              ? AppColors.white
                                              : AppColors.primaryColor1,
                                        ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.dp),
                  Obx(
                    () => controller.isLoading.value
                        ? const Expanded(
                            child: Center(child: CircularProgressIndicator()))
                        : Expanded(
                            child: controller.galleryMedia.isEmpty
                                ? Center(
                                    child: AppText(
                                        text: AppString.noMediaFound,
                                        fontSize: 16.dp))
                                : GridView.builder(
                                    key: ValueKey(
                                        controller.galleryMedia.length),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 8,
                                      mainAxisSpacing: 8,
                                    ),
                                    itemCount:
                                        controller.galleryMedia.length + 1,
                                    itemBuilder: (context, index) {
                                      if (index == 0) {
                                        return GestureDetector(
                                          onTap: () => controller
                                              .chooseMediaSource(context),
                                          child: Container(
                                            color: AppColors.black,
                                            padding: const EdgeInsets.all(19),
                                            child: const IconWidget(
                                                image: IconsAsset.camera),
                                          ),
                                        );
                                      }
                                      return FutureBuilder<File?>(
                                        future: controller
                                            .galleryMedia[index - 1].file,
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                                  ConnectionState.done &&
                                              snapshot.hasData) {
                                            final media = controller
                                                .galleryMedia[index - 1];

                                            return GestureDetector(
                                                onTap: () {
                                                  // controller
                                                  //     .handleGallerySelection(
                                                  //         index,
                                                  //         snapshot.data!);
                                                },
                                                child: Stack(
                                                  children: [
                                                    Container(
                                                        color: AppColors.black,
                                                        child: Center(
                                                          child: media.type ==
                                                                  AssetType
                                                                      .video
                                                              ? FutureBuilder<
                                                                  Uint8List?>(
                                                                  future: media
                                                                      .thumbnailDataWithSize(
                                                                    const ThumbnailSize(
                                                                        200,
                                                                        200),
                                                                  ),
                                                                  builder: (context,
                                                                      thumbnailSnapshot) {
                                                                    if (thumbnailSnapshot.connectionState ==
                                                                            ConnectionState
                                                                                .done &&
                                                                        thumbnailSnapshot
                                                                            .hasData) {
                                                                      return Stack(
                                                                        children: [
                                                                          Image
                                                                              .memory(
                                                                            thumbnailSnapshot.data!,
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                          const Positioned
                                                                              .fill(
                                                                            child:
                                                                                Center(
                                                                              child: Icon(Icons.play_circle_fill, color: Colors.white, size: 40),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      );
                                                                    } else {
                                                                      return Container(
                                                                        color: Colors
                                                                            .grey[300],
                                                                        child: const Center(
                                                                            child:
                                                                                CircularProgressIndicator()),
                                                                      );
                                                                    }
                                                                  },
                                                                )
                                                              : Image.file(
                                                                  snapshot
                                                                      .data!,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                        )),
                                                    Obx(
                                                      () => controller
                                                              .selectedMediaIndices
                                                              .contains(index)
                                                          ? Positioned.fill(
                                                              child: Center(
                                                                child:
                                                                    IconWidget(
                                                                  image:
                                                                      IconsAsset
                                                                          .check,
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          13),
                                                                  backgroundColor:
                                                                      AppColors
                                                                          .white,
                                                                  borderRadius:
                                                                      110,
                                                                ),
                                                              ),
                                                            )
                                                          : Container(),
                                                    )
                                                  ],
                                                ));
                                          }
                                          return Container(
                                            color: Colors.grey[300],
                                          );
                                        },
                                      );
                                    },
                                  ),
                          ),
                  ),
                ],
              ),
            )));
  }
}
