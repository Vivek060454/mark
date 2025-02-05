import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/save_offline_image.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/edit_channel_data_model.dart';
import 'package:mark_app/model/outlet_model.dart';
import 'package:mark_app/module/home/widget/menu_option_widget.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/launc_url.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/loading_widget.dart';

import '../../../model/channel_data_model.dart' as chan;
import '../../../utils/random_color.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/full_screen_image_view.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';
import '../../camera_module/screen/face_detect_camera_screen.dart';
import 'create_order_screen.dart';

class TaskFormScreenV2 extends StatefulWidget {
  final bool isEdit;
  final String? id;

  const TaskFormScreenV2({super.key, required this.isEdit, this.id});

  @override
  TaskFormScreenV2State createState() => TaskFormScreenV2State();
}

class TaskFormScreenV2State extends State<TaskFormScreenV2> {
  final MitController mitController = Get.find();
  bool isExpand = false;
  late PageController _pageController;
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      setState(() {
        currentPage = _pageController.page?.round() ?? 0;
      });
    });
    if (widget.isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getEditApiCall();
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  getEditApiCall() async {
    mitController.isLoadingImages.value = true;
    mitController.clearCons();
    await mitController.getEditFormDataApi(widget.id ?? '');
    mitController.answerList.clear();
    mitController.argDataList.clear();

    if (mitController.editFormDataModel.value.data != null) {
      final data = mitController.editFormDataModel.value.orders!;
      mitController.outletNameCon.text = data.outletName ?? '';
      mitController.selectChannel.value = data.channelName ?? '';
      mitController.selectChannelId.value = data.channelId.toString() ?? '';
      mitController.channelIndex.value = mitController.channelDataModel.value.data?.indexWhere((channel) => channel.id == data.channelId) ?? -1;
      final milestones = mitController.editFormDataModel.value.data?.milestones ?? [];
      final orderTasks = data.ordertask ?? [];

      for (int i = 0; i < milestones.length; i++) {
        if (mitController.argDataList.length <= i) {
          mitController.argDataList.add(<String>[].obs);
        }
        if (mitController.answerList.length <= i) {
          mitController.answerList.add(RxString(''));
        }
      }

      for (var milestone in milestones) {
        final matchedTask = orderTasks.firstWhere(
          (task) => task.milestoneId == milestone.id,
          orElse: () => Ordertask(),
        );

        if (matchedTask.toString() != 'null' && matchedTask.optionId != null) {
          mitController.answerList[milestones.indexOf(milestone)].value = matchedTask.optionId.toString();
        } else {
          mitController.answerList[milestones.indexOf(milestone)].value = '';
        }

        if (matchedTask.ordertaskimages != null) {
          final List<String> localImagePaths = [];
          for (var image in matchedTask.ordertaskimages!) {
            final localPath = await saveImageLocally(image.image ?? '');
            localImagePaths.add(localPath);
          }

          mitController.argDataList[milestones.indexOf(milestone)].clear();
          mitController.argDataList[milestones.indexOf(milestone)].addAll(localImagePaths);
        }
      }
      mitController.isLoadingImages.value = false;
    }
  }

  final List<Color> overlayColors = [
    Colors.red.shade100,
    Colors.red.shade200,
    Colors.red.shade300,
    Colors.red.shade400,
    Colors.red.shade500,
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    // Card dimensions
    final double cardWidth = screenWidth * 0.5; // 50% of screen width
    final double cardHeight = screenHeight * 0.3; // 30% of screen height

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        bottom: PreferredSize(preferredSize: Size(screenWidth, screenHeight * 0.03), child: Container()),
        actions: const [MenuOption()],
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        // leadingWidth: MediaQuery.of(context).size.width * 0.3,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.close,
            color: AppColors.redGradient1,
          ),
        ),
        // leading: (AppSharedPreference.getOuShortName == null ||
        //         AppSharedPreference.getOuShortName == "")
        //     ? Container()
        //     : Container(
        //         margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        //         padding: const EdgeInsets.all(8),
        //         decoration: BoxDecoration(
        //             border: Border.all(color: AppColors.markColor),
        //             borderRadius: BorderRadius.circular(6)),
        //         child: Row(
        //           mainAxisAlignment: MainAxisAlignment.center,
        //           children: [
        //             Center(
        //               child: ClipRRect(
        //                 borderRadius: BorderRadius.circular(130.dp),
        //                 child: Image.file(
        //                   File(AppSharedPreference.getOfflineOuImage ?? ''),
        //                   height: 19.dp,
        //                   width: 19.dp,
        //                   errorBuilder: (context, error, stackTrace) =>
        //                       squareNetworkCacheImgWidget(
        //                     imageUrl:
        //                         AppSharedPreference.getOnlineOuImage ?? '',
        //                     height: 22.dp,
        //                     width: 22.dp,
        //                   ),
        //                 ),
        //               ),
        //             ),
        //             // SizedBox(
        //             //   width: 6.dp,
        //             // ),
        //             AppText(
        //               text: AppSharedPreference.getOuShortName ?? '',
        //               fontWeight: FontWeight.w600,
        //               fontSize: 12.dp,
        //               color: AppColors.black,
        //             )
        //           ],
        //         ),
        //       ),
      ),
      body: Obx(
        () => mitController.isEditDataLoading.value || mitController.isChannelLoading.value || mitController.isLoadingImages.value
            ? loadingWidget()
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SizedBox(height: screenHeight*0.03,),
                    Row(
                      children: [
                        Flexible(
                          child: AppText(
                            text: mitController.outletNameCon.text,
                            fontSize: 18.dp,
                            fontWeight: FontWeight.w400,
                            fontFamily: AppString.tcccFontFamilyName,
                            color: AppColors.blackTextColor,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        MyRippleEffectWidget(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: AppColors.lightShadeGreyColor,
                              builder: (context) => CreateOrderScreen(
                                isEdit: widget.isEdit,
                              ),
                            );
                          },
                          child: Image.asset(
                            IconsAsset.edit,
                            scale: 5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    AppText(
                      text: mitController.selectChannel.value,
                      fontSize: 16.dp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black1TextColor,
                    ),
                    const SizedBox(height: 2),
                    const Divider(
                      thickness: 0.5,
                    ),
                    /* Row(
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
              ),*/
                    SizedBox(height: screenHeight * 0.04),
                    if (mitController.selectChannelId.value.isNotEmpty && mitController.channelIndex.value != -1)
                      /*Expanded(
                        child: ListView.builder(
                          itemCount: mitController
                                  .channelDataModel.value.data?[mitController.channelIndex.value].milestones?.length ??
                              0,
                          itemBuilder: (context, index) {
                            var data = mitController
                                .channelDataModel.value.data?[mitController.channelIndex.value].milestones?[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              color: getRandomColorForIndex(index, [
                                AppColors.orangeColorLight,
                                AppColors.orangeColorDark,
                                AppColors.tealColor,
                              ]),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
                                              text: '${AppString.task} ${index + 1}',
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.white,
                                            ),
                                            const SizedBox(height: 8),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              // Ensure text is aligned properly
                                              children: [
                                                AppText(
                                                  text: '${data?.title} ',
                                                  // Title part
                                                  fontSize: 14,
                                                  color: AppColors.white,
                                                  // Title text color
                                                  fontWeight: FontWeight.w600,
                                                  softWrap: true, // Allow text to wrap
                                                ),
                                                Row(
                                                  children: [
                                                    MyRippleEffectWidget(
                                                      onTap: () async => await launchURL(data?.link ?? ''),
                                                      child: const AppText(
                                                        text: 'link',
                                                        // Link part
                                                        fontSize: 14,
                                                        color: Colors.blue,
                                                        // Link text color
                                                        fontWeight: FontWeight.w600,
                                                        decoration: TextDecoration.underline, // Underline the link
                                                      ),
                                                    ),
                                                    const SizedBox(width: 10),
                                                    AppText(
                                                      text: '#${data?.hashtag ?? ''}',
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w600,
                                                      color: AppColors.white,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 16),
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
                                                    },
                                                    isSelected: RxBool(
                                                      mitController.answerList[index].value ==
                                                          data?.milestoneoptions?[optionIndex].id.toString(),
                                                    ),
                                                    onDoubleTap: () {
                                                      mitController.answerList[index].value = '';
                                                      Get.forceAppUpdate();
                                                    },
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          Get.dialog(
                                            FullScreenImageViewer(
                                              isReferenceImage: true,
                                              imageUrl: data?.image ?? '',
                                            ),
                                          );
                                        },
                                        child: squareNetworkCacheImgWidget(
                                          imageUrl: data?.image ?? '',
                                          fit: BoxFit.cover,
                                          errorWidget: (p0, p1, p2) => squareFileImage(
                                            imageUrl: data?.image ?? '',
                                            radius: 8,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    // Right section: Image upload button
                                    takeAPhotoRow(
                                      data: data,
                                      takeAPhotoOnTap: () async {
                                        // mitController.argDataList[index].clear();

                                        Get.to(() => FaceDetectCameraScreen(
                                              index: index,
                                            ));
                                      },
                                      argData: mitController.argDataList[index],
                                      clearFile: () {
                                        mitController.argDataList[index].clear();
                                        Get.forceAppUpdate();
                                      },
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
                              ),
                            );
                          },
                        ),
                      ),*/
                      Center(
                        child: Container(
                          decoration: BoxDecoration(border: Border.all(color: AppColors.black), borderRadius: BorderRadius.circular(10)),
                          height: screenHeight * 0.45,
                          width: screenWidth * 0.8,
                          child: Stack(
                            children: [
                              // PageView
                              PageView.builder(
                                controller: _pageController,
                                itemCount: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?.length ?? 0,
                                itemBuilder: (context, index) {
                                  var data = mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[index];
                                  var itemCount = mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?.length;
                                  return !isExpand
                                      ? Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(16),
                                            child: Stack(
                                              // fit: StackFit.,
                                              children: [
                                                // Background Image
                                                Container(
                                                  height: screenHeight * 0.45,
                                                  decoration: BoxDecoration(
                                                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), offset: Offset(0, 4))]),
                                                  foregroundDecoration:
                                                      BoxDecoration(image: DecorationImage(image: NetworkImage(data?.image), fit: BoxFit.fill)),
                                                  // child: squareNetworkCacheImgWidget(
                                                  //   height: 200,
                                                  //   imageUrl: data?.image ?? '',
                                                  //   fit: BoxFit.contain,
                                                  //   errorWidget: (context, error, stackTrace) => squareFileImage(
                                                  //     imageUrl: data?.image ?? '',
                                                  //     radius: 16,
                                                  //   ),
                                                  // ),
                                                ),
                                                // Gradient Overlay
                                                // Container(
                                                //   decoration: BoxDecoration(
                                                //     gradient: LinearGradient(
                                                //       begin: Alignment.topCenter,
                                                //       end: Alignment.bottomCenter,
                                                //       colors: [
                                                //         Colors.black.withOpacity(0.3),
                                                //         Colors.black.withOpacity(0.6),
                                                //       ],
                                                //     ),
                                                //   ),
                                                // ),
                                                // Content
                                                Padding(
                                                  padding: const EdgeInsets.all(16.0),
                                                  child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Column(
                                                        mainAxisAlignment: MainAxisAlignment.end,
                                                        children: [
                                                          AppText(
                                                            text: 'Task ${index + 1}',
                                                            color: AppColors.black, fontWeight: FontWeight.w600, fontSize: 30.dp,
                                                            // shadow: [
                                                            //   BoxShadow(color: AppColors.black.withOpacity(0.2),offset: Offset(0, 2),spreadRadius: 3,blurRadius: 2)
                                                            // ],
                                                          ),
                                                          AppText(
                                                            text: 'Tap to view',
                                                            fontSize: 15.dp,
                                                            color: AppColors.black,
                                                            fontWeight: FontWeight.w600,
                                                            // shadow: [
                                                            //   BoxShadow(color: AppColors.black.withOpacity(0.2),offset: Offset(0, 2),spreadRadius: 3,blurRadius: 2)
                                                            // ],
                                                          ),
                                                        ],
                                                      ),
                                                      Spacer(),
                                                      GestureDetector(
                                                        onTap: (){
                                                          isExpand = true;
                                                          setState(() {

                                                          });
                                                        },
                                                        child: Container(
                                                          padding: EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color: AppColors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              boxShadow: [
                                                                BoxShadow(
                                                                    color: AppColors.black.withOpacity(0.2),
                                                                    offset: Offset(0, 2),
                                                                    spreadRadius: 3,
                                                                    blurRadius: 2)
                                                              ]),
                                                          child: Icon(
                                                            Icons.open_in_full,
                                                            color: Colors.black,
                                                            size: 24,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      : Container(
                                          decoration:  BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(10),
                                            
                                          ),
                                          padding: EdgeInsets.all(15),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  AppText(text: "Task ${index +1}",color: AppColors.red,fontSize: 20.dp,),
                                                  AppText(text: " of ${itemCount}",color: AppColors.grey,fontSize: 14.dp,),
                                                  Spacer(),
                                                  GestureDetector(
                                                    onTap: (){
                                                      isExpand = false;
                                                      setState(() {});
                                                    },
                                                      child: SvgPicture.asset("assets/icons/cancel.svg"))

                                                ],
                                              ),
                                              SizedBox(height: 10,),
                                              AppText(text: data?.title ??""),
                                              SizedBox(height: 10,),
                                              Row(
                                                children: [
                                                  MyRippleEffectWidget(
                                                    onTap: () async => await launchURL(data?.link ?? ''),
                                                    child: const AppText(
                                                      text: 'link',
                                                      // Link part
                                                      fontSize: 14,
                                                      color: Colors.blue,
                                                      // Link text color
                                                      fontWeight: FontWeight.w600,
                                                      decoration: TextDecoration.underline, // Underline the link
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  AppText(
                                                    text: '#${data?.hashtag ?? ''}',
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.white,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 10,),
                                               ...List.generate(
                                                  data?.milestoneoptions?.length ?? 0,
                                                      (optionIndex) {
                                                    return selectOptionRadio(
                                                      title: data?.milestoneoptions?[optionIndex].option ?? '-',
                                                      onTap: () {
                                                        mitController.answerList[index].value =
                                                            (data?.milestoneoptions?[optionIndex].id ?? 0).toString();
                                                        Get.forceAppUpdate();
                                                      },
                                                      isSelected: RxBool(
                                                        mitController.answerList[index].value ==
                                                            data?.milestoneoptions?[optionIndex].id.toString(),
                                                      ),
                                                      onDoubleTap: () {
                                                        mitController.answerList[index].value = '';
                                                        Get.forceAppUpdate();
                                                      },
                                                    );
                                                  },
                                                ),
                                              Spacer(),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        Get.dialog(
                                                          FullScreenImageViewer(
                                                            isReferenceImage: true,
                                                            imageUrl: data?.image ?? '',
                                                          ),
                                                        );
                                                      },
                                                      child: Container(
                                                        height:100,
                                                        // width:150,
                                                        decoration:BoxDecoration(borderRadius: BorderRadius.circular(10)),
                                                        child: squareNetworkCacheImgWidget(
                                                          radius: 10,
                                                          imageUrl: data?.image ?? '',
                                                          fit: BoxFit.cover,
                                                          errorWidget: (p0, p1, p2) => squareFileImage(
                                                            imageUrl: data?.image ?? '',
                                                            radius: 8,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 10,),
                                                  Expanded(
                                                    child: Container(
                                                      height:100,
                                                      child: takeAPhotoRow(
                                                        data: data,
                                                        takeAPhotoOnTap: () async {
                                                          // mitController.argDataList[index].clear();
                                                    
                                                          Get.to(() => FaceDetectCameraScreen(
                                                            index: index,
                                                          ));
                                                        },
                                                        argData: mitController.argDataList[index],
                                                        clearFile: () {
                                                          mitController.argDataList[index].clear();
                                                          Get.forceAppUpdate();
                                                        },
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
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ));

                                },
                              ),
                              // Navigation Buttons
                            ],
                          ),
                        ),
                      ),
                    Spacer(),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 32,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Previous Button
                          if (currentPage > 0)
                            GestureDetector(
                                onTap: () {
                                  _pageController.previousPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.decelerate,
                                  );
                                },
                                child: const Icon(
                                  Icons.arrow_back_ios,
                                  color: AppColors.redColor,
                                )),
                          // if (currentPage > 0) const SizedBox(width: 16),
                          ...List.generate(mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?.length ?? 0,
                              (index) {
                            var data = mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: TweenAnimationBuilder<double>(
                                duration: const Duration(milliseconds: 300),
                                tween: Tween<double>(
                                  begin: 1.0,
                                  end: index == currentPage ? 1.2 : 1.0,
                                ),
                                builder: (context, scale, child) {
                                  return Transform.scale(
                                    scale: scale,
                                    child: Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: /* index < completedTasks.length && completedTasks[index]
                                      ? Colors.green
                                      : */
                                            Colors.grey.shade300,
                                      ),
                                      child: Center(
                                        child: Icon(
                                          /* index < completedTasks.length && completedTasks[index]
                                        ? Icons.check
                                        : */
                                          Icons.close,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          }),
                          // Page Indicator
                          // Text(
                          //   '${currentPage + 1} / ${mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?.length}',
                          //   style: const TextStyle(
                          //     color: Colors.white,
                          //     fontSize: 18,
                          //     fontWeight: FontWeight.bold,
                          //   ),
                          // ),
                          if (currentPage < mitController.channelDataModel.value.data![mitController.channelIndex.value].milestones!.length - 1)
                            const SizedBox(width: 16),
                          // Next Button
                          if (currentPage < mitController.channelDataModel.value.data![mitController.channelIndex.value].milestones!.length - 1)
                            GestureDetector(
                                onTap: () {
                                  _pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.decelerate,
                                  );
                                },
                                child: const Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColors.redColor,
                                )),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: ElevatedButton(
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
                                    !RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(mitController.outletNameCon.text)) {
                                  AppSnackBar.showSnackBar(
                                    title: 'Error',
                                    message: 'Only letters, numbers, and spaces are allowed',
                                  );
                                } else if (mitController.selectChannel.value.isEmpty || mitController.selectChannelId.value.isEmpty) {
                                  AppSnackBar.showSnackBar(
                                    title: 'Error',
                                    message: 'Please select channel',
                                  );
                                } else {
                                  bool answerListValidation = mitController.answerList.any((item) => item.isNotEmpty);
                                  bool allAnswerListFilledUpValidation = mitController.answerList.any((item) => item.isEmpty);
                                  bool imageListValidation = mitController.argDataList.any((item) => item.isNotEmpty);
                                  // bool mismatchedAnswerImage = false;
                                  // bool validPairFound = false;

                                  // int maxLength = mitController.answerList.length;
                                  // if (mitController.argDataList.length > maxLength) {
                                  //   maxLength = mitController.argDataList.length;
                                  // }
                                  //
                                  // for (int i = 0; i < maxLength; i++) {
                                  //   bool hasAnswer =
                                  //       i < mitController.answerList.length && mitController.answerList[i].isNotEmpty;
                                  //   bool hasImage =
                                  //       i < mitController.argDataList.length && mitController.argDataList[i].isNotEmpty;
                                  //
                                  //   if (hasImage && !hasAnswer) {
                                  //     mismatchedAnswerImage = true;
                                  //     break;
                                  //   }
                                  //
                                  //   if (hasAnswer && hasImage) {
                                  //     validPairFound = true;
                                  //   }
                                  // }

                                  // if (!validPairFound) {
                                  //   AppSnackBar.showSnackBar(
                                  //     title: 'Error',
                                  //     message: 'Please answer at least one question and upload an image for it',
                                  //   );
                                  // } else
                                  if (!answerListValidation) {
                                    AppSnackBar.showSnackBar(
                                      title: 'Error',
                                      message: 'Please answer at least one question',
                                    );
                                  }
                                  //   else if (mismatchedAnswerImage) {
                                  //   AppSnackBar.showSnackBar(
                                  //     title: 'Error',
                                  //     message: 'For each image clicked, you must answer that question',
                                  //   );
                                  // }
                                  else {
                                    if (!imageListValidation && !allAnswerListFilledUpValidation) {
                                      AppSnackBar.showSnackBar(
                                        title: 'Error',
                                        message: 'Please upload at least one image',
                                      );
                                    } else {
                                      ///
                                      if (mitController.answerList.length == 3) {
                                        final newOutlet = Outlet(
                                          orderId: widget.isEdit ? widget.id : '',
                                          outletName: mitController.outletNameCon.text,
                                          channelName: mitController.selectChannel.value,
                                          channelId: mitController.selectChannelId.value,
                                          ml1Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id
                                                  .toString() ??
                                              '',
                                          ml1Ans: mitController.answerList[0].value,
                                          ml1Img: mitController.argDataList[0],
                                          ml2Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id
                                                  .toString() ??
                                              '',
                                          ml2Ans: mitController.answerList[1].value,
                                          ml2Img: mitController.argDataList[1],
                                          ml3Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id
                                                  .toString() ??
                                              '',
                                          ml3Ans: mitController.answerList[2].value,
                                          ml3Img: mitController.argDataList[2],
                                          isApproved1: mitController.imageSelected.value.split('+').first == '0' ? '1' : '0',
                                          isApproved2: mitController.imageSelected.value.split('+').first == '1' ? '1' : '0',
                                          isApproved3: mitController.imageSelected.value.split('+').first == '2' ? '1' : '0',
                                          isApproved4: mitController.imageSelected.value.split('+').first == '3' ? '1' : '0',
                                          isApproved5: mitController.imageSelected.value.split('+').first == '4' ? '1' : '0',
                                          createdAt: DateTime.now().toString().split('.').first,
                                          isSynced: false,
                                          userId: AppSharedPreference.getRlId.toString(),
                                        );

                                        await mitController.addOutlet(newOutlet);
                                      } else if (mitController.answerList.length == 4) {
                                        final newOutlet = Outlet(
                                          orderId: widget.isEdit ? widget.id : '',
                                          outletName: mitController.outletNameCon.text,
                                          channelName: mitController.selectChannel.value,
                                          channelId: mitController.selectChannelId.value,
                                          ml1Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id
                                                  .toString() ??
                                              '',
                                          ml1Ans: mitController.answerList[0].value,
                                          ml1Img: mitController.argDataList[0],
                                          ml2Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id
                                                  .toString() ??
                                              '',
                                          ml2Ans: mitController.answerList[1].value,
                                          ml2Img: mitController.argDataList[1],
                                          ml3Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id
                                                  .toString() ??
                                              '',
                                          ml3Ans: mitController.answerList[2].value,
                                          ml3Img: mitController.argDataList[2],
                                          ml4Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id
                                                  .toString() ??
                                              '',
                                          ml4Ans: mitController.answerList[3].value,
                                          ml4Img: mitController.argDataList[3],
                                          isApproved1: mitController.imageSelected.value.split('+').first == '0' ? '1' : '0',
                                          isApproved2: mitController.imageSelected.value.split('+').first == '1' ? '1' : '0',
                                          isApproved3: mitController.imageSelected.value.split('+').first == '2' ? '1' : '0',
                                          isApproved4: mitController.imageSelected.value.split('+').first == '3' ? '1' : '0',
                                          isApproved5: mitController.imageSelected.value.split('+').first == '4' ? '1' : '0',
                                          createdAt: DateTime.now().toString().split('.').first,
                                          isSynced: false,
                                          userId: AppSharedPreference.getRlId.toString(),
                                        );
                                        await mitController.addOutlet(newOutlet);
                                      } else if (mitController.answerList.length == 5) {
                                        final newOutlet = Outlet(
                                          orderId: widget.isEdit ? widget.id : '',
                                          outletName: mitController.outletNameCon.text,
                                          channelName: mitController.selectChannel.value,
                                          channelId: mitController.selectChannelId.value,
                                          ml1Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id
                                                  .toString() ??
                                              '',
                                          ml1Ans: mitController.answerList[0].value,
                                          ml1Img: mitController.argDataList[0],
                                          ml2Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id
                                                  .toString() ??
                                              '',
                                          ml2Ans: mitController.answerList[1].value,
                                          ml2Img: mitController.argDataList[1],
                                          ml3Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id
                                                  .toString() ??
                                              '',
                                          ml3Ans: mitController.answerList[2].value,
                                          ml3Img: mitController.argDataList[2],
                                          ml4Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id
                                                  .toString() ??
                                              '',
                                          ml4Ans: mitController.answerList[3].value,
                                          ml4Img: mitController.argDataList[3],
                                          ml5Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id
                                                  .toString() ??
                                              '',
                                          ml5Ans: mitController.answerList[4].value,
                                          ml5Img: mitController.argDataList[4],
                                          isApproved1: mitController.imageSelected.value.split('+').first == '0' ? '1' : '0',
                                          isApproved2: mitController.imageSelected.value.split('+').first == '1' ? '1' : '0',
                                          isApproved3: mitController.imageSelected.value.split('+').first == '2' ? '1' : '0',
                                          isApproved4: mitController.imageSelected.value.split('+').first == '3' ? '1' : '0',
                                          isApproved5: mitController.imageSelected.value.split('+').first == '4' ? '1' : '0',
                                          createdAt: DateTime.now().toString().split('.').first,
                                          isSynced: false,
                                          userId: AppSharedPreference.getRlId.toString(),
                                        );
                                        await mitController.addOutlet(newOutlet);
                                      }
                                    }
                                  }
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.redGradient1,
                          minimumSize: Size(screenWidth * 0.5, 50),
                        ),
                        child: Obx(
                          () => AppText(
                            text: mitController.isSubmitLoading.value ? 'Loading...' : "Submit",
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget takeAPhotoRow({
    void Function()? takeAPhotoOnTap,
    void Function()? noFileChosenOnTap,
    void Function()? clearFile,
    required RxList<String> argData,
    required chan.Milestone? data,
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
                bottomLeft: Radius.circular(16),
                topLeft: Radius.circular(16),
              ),
              color: Colors.grey.shade200,
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
                topLeft: Radius.circular(16),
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
                          ///uncomment this for showing image in background
                          // SizedBox(
                          //   width: double.infinity,
                          //   height: double.infinity,
                          //   child: squareNetworkCacheImgWidget(
                          //     imageUrl: data?.image ?? '',
                          //     fit: BoxFit.cover,
                          //     errorWidget: (p0, p1, p2) => squareFileImage(
                          //       imageUrl: data?.image ?? '',
                          //       radius: 8,
                          //     ),
                          //   ),
                          // ),
                          SizedBox(
                            width: double.infinity,
                            height: double.infinity,
                            child: Container(color: AppColors.red),
                          ),
                          Center(
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.blackTF.withOpacity(0.5),
                              ),
                              width: double.infinity,
                              height: double.infinity,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 5),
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
                    color: Colors.black.withOpacity(0.5), // Background for contrast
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

          /// un comment this for two image selection
          // if (argData.length == 1)
          //   Align(
          //     alignment: Alignment.bottomCenter,
          //     child: Padding(
          //       padding: const EdgeInsets.only(bottom: 8.0),
          //       child: MyRippleEffectWidget(
          //         onTap: takeAPhotoOnTap,
          //         child: Container(
          //           decoration: BoxDecoration(color: AppColors.blackTF.withOpacity(0.5)),
          //           child: Padding(
          //             padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 5),
          //             child: AppText(
          //               text: AppString.takeAPhoto,
          //               color: AppColors.white,
          //               textAlign: TextAlign.center,
          //               fontSize: 13.dp,
          //               fontWeight: FontWeight.w600,
          //             ),
          //           ),
          //         ),
          //       ),
          //     ),
          //   )
        ],
      ),
    );
  }

  Widget selectOptionRadio({
    required String title,
    required RxBool isSelected,
    required void Function() onTap,
    required void Function() onDoubleTap,
  }) {
    return MyRippleEffectWidget(
      onTap: onTap,
      onDoubleTap: onDoubleTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 10.0, top: 5, bottom: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(
              () => Container(
                height: 14,
                width: 14,
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  // color: 
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.red,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,color: isSelected.value ? AppColors.red.withOpacity(0.7) : AppColors.transparent,
                  ),

                  ),
              ),
            ),
            const SizedBox(width: 10),
            AppText(
              text: title,
              fontWeight: FontWeight.w500,
              fontSize: 15.dp,
              color: AppColors.black,
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}
