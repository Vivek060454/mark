import 'dart:developer';

import 'package:card_swiper/card_swiper.dart';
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
import 'package:mark_app/module/mit/widget/translate_text.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/launc_url.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/loading_widget.dart';

import '../../../model/channel_data_model.dart' as chan;
import '../../../utils/random_color.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/full_screen_image_view.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';
import '../../camera_module/screen/face_detect_camera_screen.dart';
import 'create_order_screen.dart';
import 'dart:math' as math;

class TaskFormScreenV2 extends StatefulWidget {
  final bool isEdit;
  final String? id;
  final List<int>? submittedAns;

  const TaskFormScreenV2({super.key, required this.isEdit, this.id, this.submittedAns});

  @override
  TaskFormScreenV2State createState() => TaskFormScreenV2State();
}

class TaskFormScreenV2State extends State<TaskFormScreenV2> {
  final MitController mitController = Get.find();
  late PageController _pageController;
  SwiperController _swiperController = SwiperController();

  @override
  void initState() {
    super.initState();

    int channelIndex = mitController.channelIndex.value;

    if (channelIndex < 0 || channelIndex >= (mitController.channelDataModel.value.data?.length ?? 0)) {
      channelIndex = 0;
    }

    var milestones = mitController.channelDataModel.value.data?[channelIndex].milestones ?? [];

    if (widget.isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getEditApiCall();
      });
    }
    mitController.isExpand?.value = List.generate(milestones.length, (index) => false);
  }

  @override
  void dispose() {
    // _pageController.dispose();
    super.dispose();
  }

  getEditApiCall() async {
    mitController.isLoadingImages.value = true;
    mitController.clearCons();
    await mitController.getEditFormDataApi(widget.id ?? '').then((onValue) {});
    mitController.answerList.clear();
    mitController.argDataList.clear();
    mitController.beforeImageList.clear();
    mitController.isExpand?.clear();
    if (mitController.editFormDataModel.value.data != null) {
      final data = mitController.editFormDataModel.value.orders!;
      mitController.outletNameCon.text = data.outletName ?? '';
      mitController.selectChannel.value = data.channelName ?? '';
      mitController.selectChannelId.value = data.channelId.toString() ?? '';
      mitController.channelIndex.value =
          mitController.channelDataModel.value.data?.indexWhere((channel) => channel.id == data.channelId) ?? -1;
      final milestones = mitController.editFormDataModel.value.data?.milestones ?? [];
      log('milestones length ${milestones.length}');

      final orderTasks = data.ordertask ?? [];
      log('orderTasks length ${orderTasks.length}');

      for (int i = 0; i < milestones.length; i++) {
        if (mitController.argDataList.length <= i) {
          mitController.argDataList.add(<String>[].obs);
          mitController.beforeImageList.add(<String>[].obs);
          mitController.isExpand?.add(false);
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
          log('mitController.answerList ${mitController.answerList.length}');
        } else {
          mitController.answerList[milestones.indexOf(milestone)].value = '';
          log('mitController.answerList ${mitController.answerList.length}');
        }

        if (matchedTask.ordertaskimages != null) {
          final List<String> localImagePaths = [];
          final List<String> localBeforeImagePaths = [];
          for (var image in matchedTask.ordertaskimages!) {
            if ((image.image ?? '').isNotEmpty) {
              final localPath = await saveImageLocally(image.image ?? '');
              localImagePaths.add(localPath);
            }
            if ((image.beforeImage ?? '').isNotEmpty) {
              final localBeforeImage = await saveImageLocally(image.beforeImage ?? '');
              localBeforeImagePaths.add(localBeforeImage);
            }
          }

          mitController.argDataList[milestones.indexOf(milestone)].clear();
          mitController.beforeImageList[milestones.indexOf(milestone)].clear();
          mitController.argDataList[milestones.indexOf(milestone)].addAll(localImagePaths);
          mitController.beforeImageList[milestones.indexOf(milestone)].addAll(localBeforeImagePaths);
        }
      }
      mitController.isLoadingImages.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          if (mitController.isSubmitLoading.value) {
          } else {
            if (mitController.outletNameCon.text.trim().isEmpty) {
              AppSnackBar.showSnackBar(
                title: 'Error',
                message: 'Please add outlet name',
              );
            } else if (!RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(mitController.outletNameCon.text)) {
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
              var milestones =
                  mitController.channelDataModel.value.data?[mitController.channelIndex.value]?.milestones ?? [];

              bool isValid = true;
              List<String> validationMessages = [];

              // bool answerListValidation = mitController.answerList.any((item) => item.isNotEmpty);
              //
              // if (!answerListValidation) {
              //   AppSnackBar.showSnackBar(
              //     title: 'Error',
              //     message: 'Please answer at least one question.',
              //   );
              //   return;
              // }

              for (int i = 0; i < milestones.length; i++) {
                var typetaskId = milestones[i].taskTypeId.toString();

                bool isSpecificTaskType = typetaskId == '2' || typetaskId == '3' || typetaskId == '4';

                bool answerExists = i < mitController.answerList.length && mitController.answerList[i].isNotEmpty;

                bool imageExists = false;
                if (typetaskId == '4') {
                  imageExists = i < mitController.beforeImageList.length && mitController.beforeImageList[i].isNotEmpty;
                } else if (typetaskId == '2' || typetaskId == '3') {
                  imageExists = i < mitController.argDataList.length && mitController.argDataList[i].isNotEmpty;
                }

                if (isSpecificTaskType && answerExists && !imageExists) {
                  isValid = false;
                  validationMessages.add("For Task $typetaskId, please upload an image with your answer.");
                }

                if (isSpecificTaskType && imageExists && !answerExists) {
                  isValid = false;
                  validationMessages.add("For Task $typetaskId, please provide an answer along with the image.");
                }
              }

              if (!isValid) {
                // for (var message in validationMessages) {
                AppSnackBar.showSnackBar(
                  title: 'Error',
                  message: AppString().pleaseUploadImageWithAnswer,
                );
                // }
                return;
              }

              if (mitController.answerList.isEmpty) {
                final newOutlet = Outlet(
                  orderId: widget.isEdit ? widget.id : '',
                  outletName: mitController.outletNameCon.text,
                  channelName: mitController.selectChannel.value,
                  channelId: mitController.selectChannelId.value,
                  createdAt: DateTime.now().toString().split('.').first,
                  isSynced: false,
                  userId: AppSharedPreference.getRlId.toString(),
                );

                await mitController.addOutlet(newOutlet);
              } else {
                submitForm();
              }
            }
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          bottom: PreferredSize(preferredSize: Size(screenWidth, screenHeight * 0.03), child: Container()),
          actions: const [MenuOption()],
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () async {
              if (mitController.isSubmitLoading.value) {
              } else {
                if (mitController.outletNameCon.text.trim().isEmpty) {
                  AppSnackBar.showSnackBar(
                    title: 'Error',
                    message: 'Please add outlet name',
                  );
                } else if (!RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(mitController.outletNameCon.text)) {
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
                  var milestones =
                      mitController.channelDataModel.value.data?[mitController.channelIndex.value]?.milestones ?? [];

                  bool isValid = true;
                  List<String> validationMessages = [];

                  // bool answerListValidation = mitController.answerList.any((item) => item.isNotEmpty);
                  //
                  // if (!answerListValidation) {
                  //   AppSnackBar.showSnackBar(
                  //     title: 'Error',
                  //     message: 'Please answer at least one question.',
                  //   );
                  //   return;
                  // }

                  for (int i = 0; i < milestones.length; i++) {
                    var typetaskId = milestones[i].taskTypeId.toString();

                    bool isSpecificTaskType = typetaskId == '2' || typetaskId == '3' || typetaskId == '4';

                    bool answerExists = i < mitController.answerList.length && mitController.answerList[i].isNotEmpty;

                    bool imageExists = false;
                    if (typetaskId == '4') {
                      imageExists =
                          i < mitController.beforeImageList.length && mitController.beforeImageList[i].isNotEmpty;
                    } else if (typetaskId == '2' || typetaskId == '3') {
                      imageExists = i < mitController.argDataList.length && mitController.argDataList[i].isNotEmpty;
                    }

                    if (isSpecificTaskType && answerExists && !imageExists) {
                      isValid = false;
                      validationMessages.add("For Task $typetaskId, please upload an image with your answer.");
                    }

                    if (isSpecificTaskType && imageExists && !answerExists) {
                      isValid = false;
                      validationMessages.add("For Task $typetaskId, please provide an answer along with the image.");
                    }
                  }

                  if (!isValid) {
                    // for (var message in validationMessages) {
                    AppSnackBar.showSnackBar(
                      title: 'Error',
                      message: AppString().pleaseUploadImageWithAnswer,
                    );
                    // }
                    return;
                  }

                  if (mitController.answerList.isEmpty) {
                    final newOutlet = Outlet(
                      orderId: widget.isEdit ? widget.id : '',
                      outletName: mitController.outletNameCon.text,
                      channelName: mitController.selectChannel.value,
                      channelId: mitController.selectChannelId.value,
                      createdAt: DateTime.now().toString().split('.').first,
                      isSynced: false,
                      userId: AppSharedPreference.getRlId.toString(),
                    );

                    await mitController.addOutlet(newOutlet);
                  } else {
                    submitForm();
                  }
                }
              }
            },
            icon: Icon(
              Icons.close,
              color: AppColors.redGradient1,
            ),
          ),
        ),
        body: Obx(
          () => mitController.isEditDataLoading.value ||
                  mitController.isChannelLoading.value ||
                  mitController.isLoadingImages.value
              ? loadingWidget()
              : Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                                  callApi: false,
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
                        Container(
                          height: screenHeight * 0.46,
                          width: screenWidth * 0.9,
                          child: Swiper(
                            controller: _swiperController,
                            itemCount: mitController.channelDataModel.value.data?[mitController.channelIndex.value]
                                    .milestones?.length ??
                                0,
                            index: mitController.currentTaskPage,
                            onIndexChanged: (int index) {
                              setState(() {
                                // Flip the new card
                                mitController.isExpand?[mitController.currentTaskPage] = false; // Reset previous card
                                mitController.currentTaskPage = index;
                                mitController.isExpand?[mitController.currentTaskPage] = false; // Flip new card
                              });

                              // isExpand?[index] = false;
                              //
                              // setState(() {
                              //   currentPage = index;
                              // });
                              print("Current index: $index");
                            },
                            itemBuilder: (BuildContext context, int index) {
                              var data = mitController
                                  .channelDataModel.value.data?[mitController.channelIndex.value].milestones?[index];
                              var itemCount = mitController
                                  .channelDataModel.value.data?[mitController.channelIndex.value].milestones?.length;
                              return FlipCard(
                                isExpanded: mitController.isExpand?[index] ?? false,
                                frontWidget: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Stack(
                                    children: [
                                      Container(
                                        color: AppColors.white,
                                        child: Row(
                                          children: [
                                            // Spacer(),
                                            Expanded(
                                              child: Container(
                                                height: screenHeight * 0.45,
                                                width: screenWidth * 0.53,
                                                decoration: BoxDecoration(
                                                    color: Colors.white, borderRadius: BorderRadius.circular(30)),
                                                foregroundDecoration: BoxDecoration(
                                                  image: DecorationImage(
                                                    image: NetworkImage(data?.coverImage ?? ''),
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            // Spacer(),
                                            Container(
                                              height: screenHeight * 0.45,
                                              width: screenWidth * 0.033,
                                              color: (mitController.answerList[index].value.isNotEmpty &&
                                                      mitController.argDataList[index].isNotEmpty)
                                                  ? getRandomColorForIndex(index, [
                                                      AppColors.green.withOpacity(0.6),
                                                      AppColors.green.withOpacity(
                                                        0.5,
                                                      ),
                                                      AppColors.green.withOpacity(0.4)
                                                    ])
                                                  : getRandomColorForIndex(index, [
                                                      AppColors.red.withOpacity(0.6),
                                                      AppColors.red.withOpacity(0.5),
                                                      AppColors.red.withOpacity(0.4)
                                                    ]),
                                            )
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 1,
                                        child: MyRippleEffectWidget(
                                          onTap: () {
                                            setState(() {
                                              mitController.isExpand?[index] = true;
                                            });
                                          },
                                          child: Container(
                                            height: screenHeight * 1,
                                            width: screenWidth * 0.9,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  AppColors.blackTF.withOpacity(0),
                                                  AppColors.blackTF.withOpacity(0),
                                                  AppColors.blackTF.withOpacity(0),
                                                  AppColors.blackTF.withOpacity(0),
                                                  AppColors.blackTF.withOpacity(0),
                                                  AppColors.blackTF.withOpacity(0),
                                                  AppColors.blackTF.withOpacity(1),
                                                ],
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                AppText(
                                                  text: '${AppString().task} ${index + 1}',
                                                  color: AppColors.white,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 30.dp,
                                                ),
                                                AppText(
                                                  text: AppString().tapToView,
                                                  fontSize: 15.dp,
                                                  color: AppColors.white,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ],
                                            ),
                                            const Spacer(),
                                            GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  mitController.isExpand?[index] = true;
                                                });
                                              },
                                              child: Container(
                                                  padding: const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.white,
                                                    borderRadius: BorderRadius.circular(10),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: AppColors.black.withOpacity(0.2),
                                                        offset: const Offset(0, 2),
                                                        spreadRadius: 3,
                                                        blurRadius: 2,
                                                      ),
                                                    ],
                                                  ),
                                                  child: const IconWidget(image: IconsAsset.arrowSpread)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                backWidget: Container(
                                  margin: const EdgeInsets.all(2),
                                  height: screenHeight * 0.45,
                                  width: screenWidth * 0.9,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: (mitController.answerList[index].value.isNotEmpty &&
                                                mitController.argDataList[index].isNotEmpty)
                                            ? AppColors.green
                                            : AppColors.red),
                                  ),
                                  padding: const EdgeInsets.all(15),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          AppText(
                                            text: "${AppString().task} ${index + 1}",
                                            color: AppColors.red,
                                            fontSize: 20.dp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: AppString.aBeeZeeFont,
                                          ),
                                          AppText(
                                            text: " ${AppString().of} $itemCount",
                                            color: AppColors.grey,
                                            fontSize: 14.dp,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: AppString.aBeeZeeFont,
                                          ),
                                          const Spacer(),
                                          GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                mitController.isExpand?[index] = false;
                                              });
                                            },
                                            child: SvgPicture.asset("assets/icons/cancel.svg"),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 5),
                                      TranslateAppText(
                                        text: data?.title ?? "",
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14.dp,
                                        color: AppColors.bottomTextColor,
                                        showLoadingIfNotCached: true,
                                      ),
                                      const SizedBox(height: 5),
                                      Row(
                                        children: [
                                          if (data?.link != null && data?.taskTypeId.toString() == '5')
                                            MyRippleEffectWidget(
                                              onTap: () async => await launchURL(data?.link ?? ''),
                                              child: AppText(
                                                text: AppString().link,
                                                fontSize: 14,
                                                color: Colors.blue,
                                                fontWeight: FontWeight.w600,
                                                decoration: TextDecoration.underline,
                                              ),
                                            ),
                                          const SizedBox(width: 10),
                                          if (data?.hashtag != null)
                                            AppText(
                                              text: '#${data?.hashtag ?? ''}',
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.white,
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 5),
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
                                      const Spacer(),
                                      if (data?.taskTypeId.toString() != '1' && data?.taskTypeId.toString() != '5')
                                        Row(
                                          children: [
                                            if (data?.taskTypeId.toString() != '2' &&
                                                data?.taskTypeId.toString() != '4')
                                              Expanded(
                                                flex: 1,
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
                                                    height: screenHeight * 0.12,
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                    child: Stack(
                                                      fit: StackFit.expand,
                                                      children: [
                                                        Opacity(
                                                          opacity: 0.8,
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
                                                        Padding(
                                                          padding: const EdgeInsets.all(30.0),
                                                          child: SvgPicture.asset(
                                                            IconsAsset.expand1,
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              )
                                            else if (data?.taskTypeId.toString() == '4' &&
                                                mitController.beforeImageList[index].isNotEmpty)
                                              const SizedBox()
                                            else
                                              const Spacer(),
                                            if (data?.taskTypeId.toString() == '4') const SizedBox(width: 10),
                                            if (data?.taskTypeId.toString() == '4')
                                              Expanded(
                                                child: SizedBox(
                                                  height: screenHeight * 0.12,
                                                  child: takeAPhotoRow(
                                                    data: data,
                                                    takeAPhotoOnTap: () async {
                                                      Get.to(() => FaceDetectCameraScreen(
                                                            index: index,
                                                            beforeImage: true,
                                                          ));
                                                    },
                                                    argData: mitController.beforeImageList[index],
                                                    clearFile: () {
                                                      mitController.argDataList[index].clear();
                                                      mitController.beforeImageList[index].clear();
                                                      Get.forceAppUpdate();
                                                    },
                                                    noFileChosenOnTap: () {
                                                      if (mitController.beforeImageList[index].isNotEmpty) {
                                                        Get.dialog(
                                                          FullScreenImageViewer(
                                                            imageUrl: mitController.beforeImageList[index][0] ?? '',
                                                          ),
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ),
                                              ),
                                            const SizedBox(width: 10),
                                            if (data?.taskTypeId.toString() == '4' &&
                                                mitController.beforeImageList[index].isEmpty)
                                              const SizedBox()
                                            else
                                              Expanded(
                                                child: SizedBox(
                                                  height: screenHeight * 0.12,
                                                  child: takeAPhotoRow(
                                                    data: data,
                                                    takeAPhotoOnTap: () async {
                                                      Get.to(() => FaceDetectCameraScreen(index: index));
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
                                        ),
                                      const SizedBox(height: 4),
                                      if (data?.taskTypeId.toString() != '1' && data?.taskTypeId.toString() != '5')
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            if (data?.taskTypeId.toString() != '2' &&
                                                data?.taskTypeId.toString() != '4')
                                              Padding(
                                                padding: const EdgeInsets.only(left: 20),
                                                child: AppText(
                                                  text: AppString().referenceImage,
                                                  fontSize: 8.dp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.grey,
                                                ),
                                              )
                                            else if (data?.taskTypeId.toString() == '4' &&
                                                mitController.beforeImageList[index].isNotEmpty)
                                              const SizedBox(),
                                            if (data?.taskTypeId.toString() == '4' ||
                                                data?.taskTypeId.toString() == '2')
                                              const Spacer(),
                                            if (data?.taskTypeId.toString() == '4')
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    right: data?.taskTypeId.toString() == '4' &&
                                                            mitController.beforeImageList[index].isEmpty
                                                        ? 40
                                                        : 0),
                                                child: mitController.beforeImageList[index].isEmpty
                                                    ? AppText(
                                                        text: AppString().beforeImage,
                                                        fontSize: 8.dp,
                                                        fontWeight: FontWeight.w400,
                                                        color: AppColors.grey,
                                                        softWrap: true,
                                                      )
                                                    : MyRippleEffectWidget(
                                                        onTap: () {
                                                          mitController.beforeImageList[index].clear();
                                                          Get.to(() => FaceDetectCameraScreen(
                                                                index: index,
                                                                beforeImage: true,
                                                              ));
                                                        },
                                                        child: Padding(
                                                          padding: EdgeInsets.only(
                                                            right: data?.taskTypeId.toString() == '4' &&
                                                                    mitController.beforeImageList[index].isNotEmpty
                                                                ? 40
                                                                : 0,
                                                            left: data?.taskTypeId.toString() == '4' &&
                                                                    mitController.argDataList[index].isNotEmpty
                                                                ? 20
                                                                : 0,
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              AppText(
                                                                text: AppString().retakePhoto,
                                                                fontSize: 8.dp,
                                                                fontWeight: FontWeight.w400,
                                                                color: AppColors.redGradient1,
                                                                softWrap: true,
                                                              ),
                                                              SizedBox(width: 5.dp),
                                                              SvgPicture.asset(IconsAsset.retakeCamera),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                              ),
                                            if (data?.taskTypeId.toString() == '4' &&
                                                mitController.beforeImageList[index].isEmpty)
                                              const SizedBox.shrink()
                                            else
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    right: data?.taskTypeId.toString() == '4' &&
                                                            mitController.argDataList[index].isNotEmpty
                                                        ? 10
                                                        : data?.taskTypeId.toString() == '4'
                                                            ? 35
                                                            : 25),
                                                child: data?.taskTypeId.toString() == '4' &&
                                                        mitController.argDataList[index].isEmpty
                                                    ? AppText(
                                                        text: AppString().afterImage,
                                                        fontSize: 8.dp,
                                                        fontWeight: FontWeight.w400,
                                                        color: AppColors.grey,
                                                        softWrap: true,
                                                      )
                                                    : mitController.argDataList[index].isEmpty
                                                        ? AppText(
                                                            text: AppString().uploadTaskImage,
                                                            fontSize: 8.dp,
                                                            fontWeight: FontWeight.w400,
                                                            color: AppColors.grey,
                                                            softWrap: true,
                                                          )
                                                        : MyRippleEffectWidget(
                                                            onTap: () {
                                                              mitController.argDataList[index].clear();
                                                              Get.to(() => FaceDetectCameraScreen(index: index));
                                                            },
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                  right: data?.taskTypeId.toString() == '4' &&
                                                                          mitController.argDataList[index].isNotEmpty
                                                                      ? 15
                                                                      : 0),
                                                              child: Row(
                                                                children: [
                                                                  AppText(
                                                                    text: AppString().retakePhoto,
                                                                    fontSize: 8.dp,
                                                                    fontWeight: FontWeight.w400,
                                                                    color: AppColors.redGradient1,
                                                                    softWrap: true,
                                                                  ),
                                                                  SizedBox(width: 5.dp),
                                                                  SvgPicture.asset(IconsAsset.retakeCamera),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                              ),
                                          ],
                                        ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      Center(
                                        child: AppText(
                                          text: (data?.taskTypeId.toString() == '1' ||
                                                      data?.taskTypeId.toString() == '5') &&
                                                  (mitController.answerList[index].value.isNotEmpty)
                                              ? AppString().completed1.toUpperCase()
                                              : data?.taskTypeId.toString() == '4' &&
                                                      mitController.answerList[index].value.isNotEmpty &&
                                                      mitController.argDataList[index].isNotEmpty &&
                                                      mitController.beforeImageList[index].isNotEmpty
                                                  ? AppString().completed1.toUpperCase()
                                                  : (mitController.answerList[index].value.isNotEmpty &&
                                                          mitController.argDataList[index].isNotEmpty)
                                                      ? AppString().completed1.toUpperCase()
                                                      : AppString().inCompleted.toUpperCase(),
                                          color: (data?.taskTypeId.toString() == '1' ||
                                                      data?.taskTypeId.toString() == '5') &&
                                                  (mitController.answerList[index].value.isNotEmpty)
                                              ? AppColors.green
                                              : data?.taskTypeId.toString() == '4' &&
                                                      mitController.answerList[index].value.isNotEmpty &&
                                                      mitController.argDataList[index].isNotEmpty &&
                                                      mitController.beforeImageList[index].isNotEmpty
                                                  ? AppColors.green
                                                  : (mitController.answerList[index].value.isNotEmpty &&
                                                          mitController.argDataList[index].isNotEmpty)
                                                      ? AppColors.green
                                                      : AppColors.redColor,
                                          fontSize: 14.dp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                            itemWidth: screenWidth * 0.8,
                            curve: Curves.fastEaseInToSlowEaseOut,
                            layout: SwiperLayout.STACK,
                            axisDirection: AxisDirection.right,
                          ),
                        ),
                      const Spacer(),
                      Center(
                          child: AppText(
                        text: AppString().tasks,
                        color: AppColors.black,
                        fontWeight: FontWeight.w600,
                      )),
                      const SizedBox(
                        height: 5,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              _swiperController.previous();
                              mitController.isExpand?.clear();
                              List.generate(
                                mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones
                                        ?.length ??
                                    0,
                                (index) => mitController.isExpand?.add(false),
                              );
                              setState(() {});
                            },
                            child: const Icon(
                              Icons.arrow_back_ios,
                              color: AppColors.redColor,
                              size: 16,
                            ),
                          ),
                          Flexible(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: List.generate(
                                    mitController.channelDataModel.value.data?[mitController.channelIndex.value]
                                            .milestones?.length ??
                                        0, (index) {
                                  var data = mitController.channelDataModel.value
                                      .data?[mitController.channelIndex.value].milestones?[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                    child: TweenAnimationBuilder<double>(
                                      duration: const Duration(milliseconds: 300),
                                      tween: Tween<double>(
                                        begin: 1.0,
                                        end: index == mitController.currentTaskPage ? 1.3 : 1.0,
                                      ),
                                      builder: (context, scale, child) {
                                        return Transform.scale(
                                          scale: scale,
                                          child: Container(
                                            width: index == mitController.currentTaskPage ? 25 : 22,
                                            height: index == mitController.currentTaskPage ? 25 : 22,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: (data?.taskTypeId.toString() == '1' ||
                                                          data?.taskTypeId.toString() == '5') &&
                                                      (mitController.answerList[index].value.isNotEmpty)
                                                  ? Colors.green
                                                  : data?.taskTypeId.toString() == '4' &&
                                                          mitController.answerList[index].value.isNotEmpty &&
                                                          mitController.argDataList[index].isNotEmpty &&
                                                          mitController.beforeImageList[index].isNotEmpty
                                                      ? Colors.green
                                                      : (mitController.answerList[index].value.isNotEmpty &&
                                                              mitController.argDataList[index].isNotEmpty)
                                                          ? Colors.green
                                                          : Colors.grey.shade300,
                                            ),
                                            child: Center(
                                              child: Icon(
                                                (data?.taskTypeId.toString() == '1' ||
                                                        data?.taskTypeId.toString() == '5')
                                                    ? (mitController.answerList[index].value.isNotEmpty
                                                        ? Icons.check
                                                        : Icons.close)
                                                    : (data?.taskTypeId.toString() == '4'
                                                        ? (mitController.answerList[index].value.isNotEmpty &&
                                                                mitController.argDataList[index].isNotEmpty &&
                                                                mitController.beforeImageList[index].isNotEmpty
                                                            ? Icons.check
                                                            : Icons.close)
                                                        : (mitController.answerList[index].value.isNotEmpty &&
                                                                mitController.argDataList[index].isNotEmpty
                                                            ? Icons.check
                                                            : Icons.close)),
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
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              _swiperController.next();
                              mitController.isExpand?.clear();
                              List.generate(
                                mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones
                                        ?.length ??
                                    0,
                                (index) => mitController.isExpand?.add(false),
                              );
                              setState(() {});
                            },
                            child: const Icon(
                              Icons.arrow_forward_ios,
                              color: AppColors.redColor,
                              size: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: ElevatedButton(
                          onPressed: mitController.isSubmitLoading.value
                              ? () {}
                              : () async {
                                  if (mitController.isSubmitLoading.value) {
                                  } else {
                                    if (mitController.outletNameCon.text.trim().isEmpty) {
                                      AppSnackBar.showSnackBar(
                                        title: 'Error',
                                        message: 'Please add outlet name',
                                      );
                                    } else if (!RegExp(r'^[a-zA-Z0-9\s]+$')
                                        .hasMatch(mitController.outletNameCon.text)) {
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
                                    } else {
                                      var milestones = mitController.channelDataModel.value
                                              .data?[mitController.channelIndex.value].milestones ??
                                          [];

                                      bool isValid = true;
                                      List<String> validationMessages = [];

                                      bool answerListValidation =
                                          mitController.answerList.any((item) => item.isNotEmpty);

                                      if (!answerListValidation) {
                                        AppSnackBar.showSnackBar(
                                          title: 'Error',
                                          message: 'Please answer at least one question.',
                                        );
                                        return;
                                      }

                                      for (int i = 0; i < milestones.length; i++) {
                                        var typetaskId = milestones[i].taskTypeId.toString();

                                        bool isSpecificTaskType =
                                            typetaskId == '2' || typetaskId == '3' || typetaskId == '4';

                                        bool answerExists = i < mitController.answerList.length &&
                                            mitController.answerList[i].isNotEmpty;

                                        bool imageExists = false;
                                        if (typetaskId == '4') {
                                          imageExists = i < mitController.beforeImageList.length &&
                                              mitController.beforeImageList[i].isNotEmpty;
                                        } else if (typetaskId == '2' || typetaskId == '3') {
                                          imageExists = i < mitController.argDataList.length &&
                                              mitController.argDataList[i].isNotEmpty;
                                        }

                                        if (isSpecificTaskType && answerExists && !imageExists) {
                                          isValid = false;
                                          validationMessages
                                              .add("For Task $typetaskId, please upload an image with your answer.");
                                        }

                                        if (isSpecificTaskType && imageExists && !answerExists) {
                                          isValid = false;
                                          validationMessages.add(
                                              "For Task $typetaskId, please provide an answer along with the image.");
                                        }
                                      }

                                      if (!isValid) {
                                        // for (var message in validationMessages) {
                                        AppSnackBar.showSnackBar(
                                          title: 'Error',
                                          message: AppString().pleaseUploadImageWithAnswer,
                                        );
                                        // }
                                        return;
                                      }

                                      // bool answerListValidation = mitController.answerList.any((item) => item.isNotEmpty);
                                      // bool allAnswerListFilledUpValidation =
                                      //     mitController.answerList.any((item) => item.isEmpty);
                                      // bool imageListValidation = mitController.argDataList.any((item) => item.isNotEmpty);

                                      // if (!answerListValidation) {
                                      //   AppSnackBar.showSnackBar(
                                      //     title: 'Error',
                                      //     message: 'Please answer at least one question',
                                      //   );
                                      // } else {
                                      //   if (!imageListValidation && !allAnswerListFilledUpValidation) {
                                      //     AppSnackBar.showSnackBar(
                                      //       title: 'Error',
                                      //       message: 'Please upload at least one image',
                                      //     );
                                      //   } else {

                                      submitForm();
                                    }
                                    // }
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redGradient1,
                            minimumSize: Size(screenWidth * 0.5, 50),
                          ),
                          child: Obx(
                            () => AppText(
                              text: mitController.isSubmitLoading.value ? AppString().loading : AppString().submit,
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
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
    return Stack(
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
                                    onTap: clearFile,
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
                          child: Container(color: AppColors.boxShadeGreyColor),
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
                                    text: AppString().takeAPhoto,
                                    color: AppColors.white,
                                    textAlign: TextAlign.center,
                                    fontSize: 13.dp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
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
              onTap: clearFile,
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
                height: 16,
                width: 16,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.red, width: 2),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected.value ? AppColors.red.withOpacity(0.7) : AppColors.transparent,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            TranslateAppText(
              text: title,
              fontWeight: FontWeight.w400,
              fontSize: 15.dp,
              color: AppColors.lightTextColor,
              showLoadingIfNotCached: false,
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }

  Future<void> submitForm() async {
    if (mitController.answerList.length == 1) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );

      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 2) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );

      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 3) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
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
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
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
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 6) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 7) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 8) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 9) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 10) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 11) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 12) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 13) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 14) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 15) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 16) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 17) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        ml17Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[16].id
                .toString() ??
            '',
        ml17Ans: mitController.answerList[16].value,
        ml17Img: mitController.argDataList[16],
        ml17Before: mitController.beforeImageList[16],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 18) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        ml17Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[16].id
                .toString() ??
            '',
        ml17Ans: mitController.answerList[16].value,
        ml17Img: mitController.argDataList[16],
        ml17Before: mitController.beforeImageList[16],
        ml18Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[17].id
                .toString() ??
            '',
        ml18Ans: mitController.answerList[17].value,
        ml18Img: mitController.argDataList[17],
        ml18Before: mitController.beforeImageList[17],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 19) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        ml17Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[16].id
                .toString() ??
            '',
        ml17Ans: mitController.answerList[16].value,
        ml17Img: mitController.argDataList[16],
        ml17Before: mitController.beforeImageList[16],
        ml18Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[17].id
                .toString() ??
            '',
        ml18Ans: mitController.answerList[17].value,
        ml18Img: mitController.argDataList[17],
        ml18Before: mitController.beforeImageList[17],
        ml19Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[18].id
                .toString() ??
            '',
        ml19Ans: mitController.answerList[18].value,
        ml19Img: mitController.argDataList[18],
        ml19Before: mitController.beforeImageList[18],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 20) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        ml17Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[16].id
                .toString() ??
            '',
        ml17Ans: mitController.answerList[16].value,
        ml17Img: mitController.argDataList[16],
        ml17Before: mitController.beforeImageList[16],
        ml18Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[17].id
                .toString() ??
            '',
        ml18Ans: mitController.answerList[17].value,
        ml18Img: mitController.argDataList[17],
        ml18Before: mitController.beforeImageList[17],
        ml19Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[18].id
                .toString() ??
            '',
        ml19Ans: mitController.answerList[18].value,
        ml19Img: mitController.argDataList[18],
        ml19Before: mitController.beforeImageList[18],
        ml20Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[19].id
                .toString() ??
            '',
        ml20Ans: mitController.answerList[19].value,
        ml20Img: mitController.argDataList[19],
        ml20Before: mitController.beforeImageList[19],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 21) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        ml17Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[16].id
                .toString() ??
            '',
        ml17Ans: mitController.answerList[16].value,
        ml17Img: mitController.argDataList[16],
        ml17Before: mitController.beforeImageList[16],
        ml18Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[17].id
                .toString() ??
            '',
        ml18Ans: mitController.answerList[17].value,
        ml18Img: mitController.argDataList[17],
        ml18Before: mitController.beforeImageList[17],
        ml19Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[18].id
                .toString() ??
            '',
        ml19Ans: mitController.answerList[18].value,
        ml19Img: mitController.argDataList[18],
        ml19Before: mitController.beforeImageList[18],
        ml20Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[19].id
                .toString() ??
            '',
        ml20Ans: mitController.answerList[19].value,
        ml20Img: mitController.argDataList[19],
        ml20Before: mitController.beforeImageList[19],
        ml21Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[20].id
                .toString() ??
            '',
        ml21Ans: mitController.answerList[20].value,
        ml21Img: mitController.argDataList[20],
        ml21Before: mitController.beforeImageList[20],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 22) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        ml17Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[16].id
                .toString() ??
            '',
        ml17Ans: mitController.answerList[16].value,
        ml17Img: mitController.argDataList[16],
        ml17Before: mitController.beforeImageList[16],
        ml18Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[17].id
                .toString() ??
            '',
        ml18Ans: mitController.answerList[17].value,
        ml18Img: mitController.argDataList[17],
        ml18Before: mitController.beforeImageList[17],
        ml19Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[18].id
                .toString() ??
            '',
        ml19Ans: mitController.answerList[18].value,
        ml19Img: mitController.argDataList[18],
        ml19Before: mitController.beforeImageList[18],
        ml20Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[19].id
                .toString() ??
            '',
        ml20Ans: mitController.answerList[19].value,
        ml20Img: mitController.argDataList[19],
        ml20Before: mitController.beforeImageList[19],
        ml21Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[20].id
                .toString() ??
            '',
        ml21Ans: mitController.answerList[20].value,
        ml21Img: mitController.argDataList[20],
        ml21Before: mitController.beforeImageList[20],
        ml22Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[21].id
                .toString() ??
            '',
        ml22Ans: mitController.answerList[21].value,
        ml22Img: mitController.argDataList[21],
        ml22Before: mitController.beforeImageList[21],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 23) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        ml17Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[16].id
                .toString() ??
            '',
        ml17Ans: mitController.answerList[16].value,
        ml17Img: mitController.argDataList[16],
        ml17Before: mitController.beforeImageList[16],
        ml18Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[17].id
                .toString() ??
            '',
        ml18Ans: mitController.answerList[17].value,
        ml18Img: mitController.argDataList[17],
        ml18Before: mitController.beforeImageList[17],
        ml19Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[18].id
                .toString() ??
            '',
        ml19Ans: mitController.answerList[18].value,
        ml19Img: mitController.argDataList[18],
        ml19Before: mitController.beforeImageList[18],
        ml20Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[19].id
                .toString() ??
            '',
        ml20Ans: mitController.answerList[19].value,
        ml20Img: mitController.argDataList[19],
        ml20Before: mitController.beforeImageList[19],
        ml21Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[20].id
                .toString() ??
            '',
        ml21Ans: mitController.answerList[20].value,
        ml21Img: mitController.argDataList[20],
        ml21Before: mitController.beforeImageList[20],
        ml22Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[21].id
                .toString() ??
            '',
        ml22Ans: mitController.answerList[21].value,
        ml22Img: mitController.argDataList[21],
        ml22Before: mitController.beforeImageList[21],
        ml23Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[22].id
                .toString() ??
            '',
        ml23Ans: mitController.answerList[22].value,
        ml23Img: mitController.argDataList[22],
        ml23Before: mitController.beforeImageList[22],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 24) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        ml17Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[16].id
                .toString() ??
            '',
        ml17Ans: mitController.answerList[16].value,
        ml17Img: mitController.argDataList[16],
        ml17Before: mitController.beforeImageList[16],
        ml18Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[17].id
                .toString() ??
            '',
        ml18Ans: mitController.answerList[17].value,
        ml18Img: mitController.argDataList[17],
        ml18Before: mitController.beforeImageList[17],
        ml19Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[18].id
                .toString() ??
            '',
        ml19Ans: mitController.answerList[18].value,
        ml19Img: mitController.argDataList[18],
        ml19Before: mitController.beforeImageList[18],
        ml20Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[19].id
                .toString() ??
            '',
        ml20Ans: mitController.answerList[19].value,
        ml20Img: mitController.argDataList[19],
        ml20Before: mitController.beforeImageList[19],
        ml21Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[20].id
                .toString() ??
            '',
        ml21Ans: mitController.answerList[20].value,
        ml21Img: mitController.argDataList[20],
        ml21Before: mitController.beforeImageList[20],
        ml22Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[21].id
                .toString() ??
            '',
        ml22Ans: mitController.answerList[21].value,
        ml22Img: mitController.argDataList[21],
        ml22Before: mitController.beforeImageList[21],
        ml23Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[22].id
                .toString() ??
            '',
        ml23Ans: mitController.answerList[22].value,
        ml23Img: mitController.argDataList[22],
        ml23Before: mitController.beforeImageList[22],
        ml24Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[23].id
                .toString() ??
            '',
        ml24Ans: mitController.answerList[23].value,
        ml24Img: mitController.argDataList[23],
        ml24Before: mitController.beforeImageList[23],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    } else if (mitController.answerList.length == 25) {
      final newOutlet = Outlet(
        orderId: widget.isEdit ? widget.id : '',
        outletName: mitController.outletNameCon.text,
        channelName: mitController.selectChannel.value,
        channelId: mitController.selectChannelId.value,
        ml1Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[0].id.toString() ??
                '',
        ml1Ans: mitController.answerList[0].value,
        ml1Img: mitController.argDataList[0],
        ml1Before: mitController.beforeImageList[0],
        ml2Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[1].id.toString() ??
                '',
        ml2Ans: mitController.answerList[1].value,
        ml2Img: mitController.argDataList[1],
        ml2Before: mitController.beforeImageList[1],
        ml3Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[2].id.toString() ??
                '',
        ml3Ans: mitController.answerList[2].value,
        ml3Img: mitController.argDataList[2],
        ml3Before: mitController.beforeImageList[2],
        ml4Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[3].id.toString() ??
                '',
        ml4Ans: mitController.answerList[3].value,
        ml4Img: mitController.argDataList[3],
        ml4Before: mitController.beforeImageList[3],
        ml5Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[4].id.toString() ??
                '',
        ml5Ans: mitController.answerList[4].value,
        ml5Img: mitController.argDataList[4],
        ml5Before: mitController.beforeImageList[4],
        ml6Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[5].id.toString() ??
                '',
        ml6Ans: mitController.answerList[5].value,
        ml6Img: mitController.argDataList[5],
        ml6Before: mitController.beforeImageList[5],
        ml7Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[6].id.toString() ??
                '',
        ml7Ans: mitController.answerList[6].value,
        ml7Img: mitController.argDataList[6],
        ml7Before: mitController.beforeImageList[6],
        ml8Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[7].id.toString() ??
                '',
        ml8Ans: mitController.answerList[7].value,
        ml8Img: mitController.argDataList[7],
        ml8Before: mitController.beforeImageList[7],
        ml9Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[8].id.toString() ??
                '',
        ml9Ans: mitController.answerList[8].value,
        ml9Img: mitController.argDataList[8],
        ml9Before: mitController.beforeImageList[8],
        ml10Que:
            mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[9].id.toString() ??
                '',
        ml10Ans: mitController.answerList[9].value,
        ml10Img: mitController.argDataList[9],
        ml10Before: mitController.beforeImageList[9],
        ml11Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[10].id
                .toString() ??
            '',
        ml11Ans: mitController.answerList[10].value,
        ml11Img: mitController.argDataList[10],
        ml11Before: mitController.beforeImageList[10],
        ml12Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[11].id
                .toString() ??
            '',
        ml12Ans: mitController.answerList[11].value,
        ml12Img: mitController.argDataList[11],
        ml12Before: mitController.beforeImageList[11],
        ml13Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[12].id
                .toString() ??
            '',
        ml13Ans: mitController.answerList[12].value,
        ml13Img: mitController.argDataList[12],
        ml13Before: mitController.beforeImageList[12],
        ml14Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[13].id
                .toString() ??
            '',
        ml14Ans: mitController.answerList[13].value,
        ml14Img: mitController.argDataList[13],
        ml14Before: mitController.beforeImageList[13],
        ml15Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[14].id
                .toString() ??
            '',
        ml15Ans: mitController.answerList[14].value,
        ml15Img: mitController.argDataList[14],
        ml15Before: mitController.beforeImageList[14],
        ml16Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[15].id
                .toString() ??
            '',
        ml16Ans: mitController.answerList[15].value,
        ml16Img: mitController.argDataList[15],
        ml16Before: mitController.beforeImageList[15],
        ml17Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[16].id
                .toString() ??
            '',
        ml17Ans: mitController.answerList[16].value,
        ml17Img: mitController.argDataList[16],
        ml17Before: mitController.beforeImageList[16],
        ml18Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[17].id
                .toString() ??
            '',
        ml18Ans: mitController.answerList[17].value,
        ml18Img: mitController.argDataList[17],
        ml18Before: mitController.beforeImageList[17],
        ml19Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[18].id
                .toString() ??
            '',
        ml19Ans: mitController.answerList[18].value,
        ml19Img: mitController.argDataList[18],
        ml19Before: mitController.beforeImageList[18],
        ml20Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[19].id
                .toString() ??
            '',
        ml20Ans: mitController.answerList[19].value,
        ml20Img: mitController.argDataList[19],
        ml20Before: mitController.beforeImageList[19],
        ml21Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[20].id
                .toString() ??
            '',
        ml21Ans: mitController.answerList[20].value,
        ml21Img: mitController.argDataList[20],
        ml21Before: mitController.beforeImageList[20],
        ml22Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[21].id
                .toString() ??
            '',
        ml22Ans: mitController.answerList[21].value,
        ml22Img: mitController.argDataList[21],
        ml22Before: mitController.beforeImageList[21],
        ml23Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[22].id
                .toString() ??
            '',
        ml23Ans: mitController.answerList[22].value,
        ml23Img: mitController.argDataList[22],
        ml23Before: mitController.beforeImageList[22],
        ml24Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[23].id
                .toString() ??
            '',
        ml24Ans: mitController.answerList[23].value,
        ml24Img: mitController.argDataList[23],
        ml24Before: mitController.beforeImageList[23],
        ml25Que: mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones?[24].id
                .toString() ??
            '',
        ml25Ans: mitController.answerList[24].value,
        ml25Img: mitController.argDataList[24],
        ml25Before: mitController.beforeImageList[24],
        createdAt: DateTime.now().toString().split('.').first,
        isSynced: false,
        userId: AppSharedPreference.getRlId.toString(),
      );
      await mitController.addOutlet(newOutlet);
    }
  }
}

class FlipCard extends StatefulWidget {
  final bool isExpanded;
  final Widget frontWidget;
  final Widget backWidget;

  const FlipCard({
    super.key,
    required this.isExpanded,
    required this.frontWidget,
    required this.backWidget,
  });

  @override
  _FlipCardState createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller)
      ..addListener(() {
        setState(() {});
      });
  }

  @override
  void didUpdateWidget(covariant FlipCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded != oldWidget.isExpanded) {
      if (widget.isExpanded) {
        _controller.reverse();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: Transform(
          transform: Matrix4.rotationY(_animation.value * 345),
          alignment: Alignment.center,
          child: widget.isExpanded ? widget.backWidget : widget.frontWidget,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
