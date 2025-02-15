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

  const TaskFormScreenV2(
      {super.key, required this.isEdit, this.id, this.submittedAns});

  @override
  TaskFormScreenV2State createState() => TaskFormScreenV2State();
}

class TaskFormScreenV2State extends State<TaskFormScreenV2> {
  final MitController mitController = Get.find();
  List<bool>? isExpand = [];
  late PageController _pageController;
  int currentPage = 0;
  SwiperController _swiperController = SwiperController();

  @override
  void initState() {
    super.initState();

    int channelIndex = mitController.channelIndex.value;

    if (channelIndex < 0 ||
        channelIndex >=
            (mitController.channelDataModel.value.data?.length ?? 0)) {
      channelIndex = 0;
    }

    var milestones =
        mitController.channelDataModel.value.data?[channelIndex].milestones ??
            [];

    if (widget.isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getEditApiCall();
      });
    }
    print("edit. ${widget.isEdit}");
    isExpand = List.generate(milestones.length, (index) => false);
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

    if (mitController.editFormDataModel.value.data != null) {
      final data = mitController.editFormDataModel.value.orders!;
      mitController.outletNameCon.text = data.outletName ?? '';
      mitController.selectChannel.value = data.channelName ?? '';
      mitController.selectChannelId.value = data.channelId.toString() ?? '';
      mitController.channelIndex.value = mitController
              .channelDataModel.value.data
              ?.indexWhere((channel) => channel.id == data.channelId) ??
          -1;
      final milestones =
          mitController.editFormDataModel.value.data?.milestones ?? [];
      log('milestones length ${milestones.length}');

      final orderTasks = data.ordertask ?? [];
      log('orderTasks length ${orderTasks.length}');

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
          mitController.answerList[milestones.indexOf(milestone)].value =
              matchedTask.optionId.toString();
          log('mitController.answerList ${mitController.answerList.length}');
        } else {
          mitController.answerList[milestones.indexOf(milestone)].value = '';
          log('mitController.answerList ${mitController.answerList.length}');
        }

        if (matchedTask.ordertaskimages != null) {
          final List<String> localImagePaths = [];
          for (var image in matchedTask.ordertaskimages!) {
            final localPath = await saveImageLocally(image.image ?? '');
            localImagePaths.add(localPath);
          }

          mitController.argDataList[milestones.indexOf(milestone)].clear();
          mitController.argDataList[milestones.indexOf(milestone)]
              .addAll(localImagePaths);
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

    final double cardWidth = screenWidth * 0.5;
    final double cardHeight = screenHeight * 0.3;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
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
            log('answer length ${mitController.answerList.length}');
            log('0');
            bool answerListValidation =
                mitController.answerList.any((item) => item.isNotEmpty);
            bool allAnswerListFilledUpValidation =
                mitController.answerList.any((item) => item.isEmpty);
            bool imageListValidation =
                mitController.argDataList.any((item) => item.isNotEmpty);

            if (mitController.answerList.isEmpty) {
              final newOutlet = Outlet(
                orderId: widget.isEdit ? widget.id : '',
                outletName: mitController.outletNameCon.text,
                channelName: mitController.selectChannel.value,
                channelId: mitController.selectChannelId.value,
                isApproved1:
                    mitController.imageSelected.value.split('+').first == '0'
                        ? '1'
                        : '0',
                isApproved2:
                    mitController.imageSelected.value.split('+').first == '1'
                        ? '1'
                        : '0',
                isApproved3:
                    mitController.imageSelected.value.split('+').first == '2'
                        ? '1'
                        : '0',
                isApproved4:
                    mitController.imageSelected.value.split('+').first == '3'
                        ? '1'
                        : '0',
                isApproved5:
                    mitController.imageSelected.value.split('+').first == '4'
                        ? '1'
                        : '0',
                createdAt: DateTime.now().toString().split('.').first,
                isSynced: false,
                userId: AppSharedPreference.getRlId.toString(),
              );

              await mitController.addOutlet(newOutlet);
            } else {
              log('1');

              if (!imageListValidation && !allAnswerListFilledUpValidation) {
                AppSnackBar.showSnackBar(
                  title: 'Error',
                  message: 'Please upload at least one image',
                );
                log('2');
              } else {
                log('3');
                if (mitController.answerList.length == 1) {
                  log('4');

                  final newOutlet = Outlet(
                    orderId: widget.isEdit ? widget.id : '',
                    outletName: mitController.outletNameCon.text,
                    channelName: mitController.selectChannel.value,
                    channelId: mitController.selectChannelId.value,
                    ml1Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[0]
                            .id
                            .toString() ??
                        '',
                    ml1Ans: mitController.answerList[0].value,
                    ml1Img: mitController.argDataList[0],
                    isApproved1:
                        mitController.imageSelected.value.split('+').first ==
                                '0'
                            ? '1'
                            : '0',
                    isApproved2:
                        mitController.imageSelected.value.split('+').first ==
                                '1'
                            ? '1'
                            : '0',
                    isApproved3:
                        mitController.imageSelected.value.split('+').first ==
                                '2'
                            ? '1'
                            : '0',
                    isApproved4:
                        mitController.imageSelected.value.split('+').first ==
                                '3'
                            ? '1'
                            : '0',
                    isApproved5:
                        mitController.imageSelected.value.split('+').first ==
                                '4'
                            ? '1'
                            : '0',
                    createdAt: DateTime.now().toString().split('.').first,
                    isSynced: false,
                    userId: AppSharedPreference.getRlId.toString(),
                  );

                  await mitController.addOutlet(newOutlet);
                } else if (mitController.answerList.length == 2) {
                  log('4');

                  final newOutlet = Outlet(
                    orderId: widget.isEdit ? widget.id : '',
                    outletName: mitController.outletNameCon.text,
                    channelName: mitController.selectChannel.value,
                    channelId: mitController.selectChannelId.value,
                    ml1Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[0]
                            .id
                            .toString() ??
                        '',
                    ml1Ans: mitController.answerList[0].value,
                    ml1Img: mitController.argDataList[0],
                    ml2Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[1]
                            .id
                            .toString() ??
                        '',
                    ml2Ans: mitController.answerList[1].value,
                    ml2Img: mitController.argDataList[1],
                    isApproved1:
                        mitController.imageSelected.value.split('+').first ==
                                '0'
                            ? '1'
                            : '0',
                    isApproved2:
                        mitController.imageSelected.value.split('+').first ==
                                '1'
                            ? '1'
                            : '0',
                    isApproved3:
                        mitController.imageSelected.value.split('+').first ==
                                '2'
                            ? '1'
                            : '0',
                    isApproved4:
                        mitController.imageSelected.value.split('+').first ==
                                '3'
                            ? '1'
                            : '0',
                    isApproved5:
                        mitController.imageSelected.value.split('+').first ==
                                '4'
                            ? '1'
                            : '0',
                    createdAt: DateTime.now().toString().split('.').first,
                    isSynced: false,
                    userId: AppSharedPreference.getRlId.toString(),
                  );

                  await mitController.addOutlet(newOutlet);
                } else if (mitController.answerList.length == 3) {
                  log('4');

                  final newOutlet = Outlet(
                    orderId: widget.isEdit ? widget.id : '',
                    outletName: mitController.outletNameCon.text,
                    channelName: mitController.selectChannel.value,
                    channelId: mitController.selectChannelId.value,
                    ml1Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[0]
                            .id
                            .toString() ??
                        '',
                    ml1Ans: mitController.answerList[0].value,
                    ml1Img: mitController.argDataList[0],
                    ml2Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[1]
                            .id
                            .toString() ??
                        '',
                    ml2Ans: mitController.answerList[1].value,
                    ml2Img: mitController.argDataList[1],
                    ml3Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[2]
                            .id
                            .toString() ??
                        '',
                    ml3Ans: mitController.answerList[2].value,
                    ml3Img: mitController.argDataList[2],
                    isApproved1:
                        mitController.imageSelected.value.split('+').first ==
                                '0'
                            ? '1'
                            : '0',
                    isApproved2:
                        mitController.imageSelected.value.split('+').first ==
                                '1'
                            ? '1'
                            : '0',
                    isApproved3:
                        mitController.imageSelected.value.split('+').first ==
                                '2'
                            ? '1'
                            : '0',
                    isApproved4:
                        mitController.imageSelected.value.split('+').first ==
                                '3'
                            ? '1'
                            : '0',
                    isApproved5:
                        mitController.imageSelected.value.split('+').first ==
                                '4'
                            ? '1'
                            : '0',
                    createdAt: DateTime.now().toString().split('.').first,
                    isSynced: false,
                    userId: AppSharedPreference.getRlId.toString(),
                  );

                  await mitController.addOutlet(newOutlet);
                } else if (mitController.answerList.length == 4) {
                  log('5');

                  final newOutlet = Outlet(
                    orderId: widget.isEdit ? widget.id : '',
                    outletName: mitController.outletNameCon.text,
                    channelName: mitController.selectChannel.value,
                    channelId: mitController.selectChannelId.value,
                    ml1Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[0]
                            .id
                            .toString() ??
                        '',
                    ml1Ans: mitController.answerList[0].value,
                    ml1Img: mitController.argDataList[0],
                    ml2Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[1]
                            .id
                            .toString() ??
                        '',
                    ml2Ans: mitController.answerList[1].value,
                    ml2Img: mitController.argDataList[1],
                    ml3Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[2]
                            .id
                            .toString() ??
                        '',
                    ml3Ans: mitController.answerList[2].value,
                    ml3Img: mitController.argDataList[2],
                    ml4Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[3]
                            .id
                            .toString() ??
                        '',
                    ml4Ans: mitController.answerList[3].value,
                    ml4Img: mitController.argDataList[3],
                    isApproved1:
                        mitController.imageSelected.value.split('+').first ==
                                '0'
                            ? '1'
                            : '0',
                    isApproved2:
                        mitController.imageSelected.value.split('+').first ==
                                '1'
                            ? '1'
                            : '0',
                    isApproved3:
                        mitController.imageSelected.value.split('+').first ==
                                '2'
                            ? '1'
                            : '0',
                    isApproved4:
                        mitController.imageSelected.value.split('+').first ==
                                '3'
                            ? '1'
                            : '0',
                    isApproved5:
                        mitController.imageSelected.value.split('+').first ==
                                '4'
                            ? '1'
                            : '0',
                    createdAt: DateTime.now().toString().split('.').first,
                    isSynced: false,
                    userId: AppSharedPreference.getRlId.toString(),
                  );
                  await mitController.addOutlet(newOutlet);
                } else if (mitController.answerList.length == 5) {
                  log('6');

                  final newOutlet = Outlet(
                    orderId: widget.isEdit ? widget.id : '',
                    outletName: mitController.outletNameCon.text,
                    channelName: mitController.selectChannel.value,
                    channelId: mitController.selectChannelId.value,
                    ml1Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[0]
                            .id
                            .toString() ??
                        '',
                    ml1Ans: mitController.answerList[0].value,
                    ml1Img: mitController.argDataList[0],
                    ml2Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[1]
                            .id
                            .toString() ??
                        '',
                    ml2Ans: mitController.answerList[1].value,
                    ml2Img: mitController.argDataList[1],
                    ml3Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[2]
                            .id
                            .toString() ??
                        '',
                    ml3Ans: mitController.answerList[2].value,
                    ml3Img: mitController.argDataList[2],
                    ml4Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[3]
                            .id
                            .toString() ??
                        '',
                    ml4Ans: mitController.answerList[3].value,
                    ml4Img: mitController.argDataList[3],
                    ml5Que: mitController
                            .channelDataModel
                            .value
                            .data?[mitController.channelIndex.value]
                            .milestones?[4]
                            .id
                            .toString() ??
                        '',
                    ml5Ans: mitController.answerList[4].value,
                    ml5Img: mitController.argDataList[4],
                    isApproved1:
                        mitController.imageSelected.value.split('+').first ==
                                '0'
                            ? '1'
                            : '0',
                    isApproved2:
                        mitController.imageSelected.value.split('+').first ==
                                '1'
                            ? '1'
                            : '0',
                    isApproved3:
                        mitController.imageSelected.value.split('+').first ==
                                '2'
                            ? '1'
                            : '0',
                    isApproved4:
                        mitController.imageSelected.value.split('+').first ==
                                '3'
                            ? '1'
                            : '0',
                    isApproved5:
                        mitController.imageSelected.value.split('+').first ==
                                '4'
                            ? '1'
                            : '0',
                    createdAt: DateTime.now().toString().split('.').first,
                    isSynced: false,
                    userId: AppSharedPreference.getRlId.toString(),
                  );
                  await mitController.addOutlet(newOutlet);
                }
                log('7');
              }
            }
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          bottom: PreferredSize(
              preferredSize: Size(screenWidth, screenHeight * 0.03),
              child: Container()),
          actions: const [MenuOption()],
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: mitController.isSubmitLoading.value
                ? () {}
                : () async {
                    if (mitController.outletNameCon.text.trim().isEmpty) {
                      AppSnackBar.showSnackBar(
                        title: 'Error',
                        message: 'Please add outlet name',
                      );
                    } else if (!RegExp(r'^[a-zA-Z0-9\s]+$')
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
                      log('answer length ${mitController.answerList.length}');
                      log('0');
                      bool answerListValidation = mitController.answerList
                          .any((item) => item.isNotEmpty);
                      bool allAnswerListFilledUpValidation =
                          mitController.answerList.any((item) => item.isEmpty);
                      bool imageListValidation = mitController.argDataList
                          .any((item) => item.isNotEmpty);

                      if (mitController.answerList.isEmpty) {
                        final newOutlet = Outlet(
                          orderId: widget.isEdit ? widget.id : '',
                          outletName: mitController.outletNameCon.text,
                          channelName: mitController.selectChannel.value,
                          channelId: mitController.selectChannelId.value,
                          isApproved1: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '0'
                              ? '1'
                              : '0',
                          isApproved2: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '1'
                              ? '1'
                              : '0',
                          isApproved3: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '2'
                              ? '1'
                              : '0',
                          isApproved4: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '3'
                              ? '1'
                              : '0',
                          isApproved5: mitController.imageSelected.value
                                      .split('+')
                                      .first ==
                                  '4'
                              ? '1'
                              : '0',
                          createdAt: DateTime.now().toString().split('.').first,
                          isSynced: false,
                          userId: AppSharedPreference.getRlId.toString(),
                        );
                      } else {
                        log('1');

                        if (!imageListValidation &&
                            !allAnswerListFilledUpValidation) {
                          AppSnackBar.showSnackBar(
                            title: 'Error',
                            message: 'Please upload at least one image',
                          );
                          log('2');
                        } else {
                          log('3 ----- ${mitController.answerList.length} --- ${mitController.answerList}');
                          if (mitController.answerList.length == 1) {
                            log('length 1');

                            final newOutlet = Outlet(
                              orderId: widget.isEdit ? widget.id : '',
                              outletName: mitController.outletNameCon.text,
                              channelName: mitController.selectChannel.value,
                              channelId: mitController.selectChannelId.value,
                              ml1Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[0]
                                      .id
                                      .toString() ??
                                  '',
                              ml1Ans: mitController.answerList[0].value,
                              ml1Img: mitController.argDataList[0],
                              isApproved1: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '0'
                                  ? '1'
                                  : '0',
                              isApproved2: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '1'
                                  ? '1'
                                  : '0',
                              isApproved3: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '2'
                                  ? '1'
                                  : '0',
                              isApproved4: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '3'
                                  ? '1'
                                  : '0',
                              isApproved5: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '4'
                                  ? '1'
                                  : '0',
                              createdAt:
                                  DateTime.now().toString().split('.').first,
                              isSynced: false,
                              userId: AppSharedPreference.getRlId.toString(),
                            );

                            await mitController.addOutlet(newOutlet);
                          } else if (mitController.answerList.length == 2) {
                            log('length 2');

                            final newOutlet = Outlet(
                              orderId: widget.isEdit ? widget.id : '',
                              outletName: mitController.outletNameCon.text,
                              channelName: mitController.selectChannel.value,
                              channelId: mitController.selectChannelId.value,
                              ml1Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[0]
                                      .id
                                      .toString() ??
                                  '',
                              ml1Ans: mitController.answerList[0].value,
                              ml1Img: mitController.argDataList[0],
                              ml2Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[1]
                                      .id
                                      .toString() ??
                                  '',
                              ml2Ans: mitController.answerList[1].value,
                              ml2Img: mitController.argDataList[1],
                              isApproved1: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '0'
                                  ? '1'
                                  : '0',
                              isApproved2: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '1'
                                  ? '1'
                                  : '0',
                              isApproved3: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '2'
                                  ? '1'
                                  : '0',
                              isApproved4: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '3'
                                  ? '1'
                                  : '0',
                              isApproved5: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '4'
                                  ? '1'
                                  : '0',
                              createdAt:
                                  DateTime.now().toString().split('.').first,
                              isSynced: false,
                              userId: AppSharedPreference.getRlId.toString(),
                            );

                            await mitController.addOutlet(newOutlet);
                          } else if (mitController.answerList.length == 3) {
                            log('length 3');

                            final newOutlet = Outlet(
                              orderId: widget.isEdit ? widget.id : '',
                              outletName: mitController.outletNameCon.text,
                              channelName: mitController.selectChannel.value,
                              channelId: mitController.selectChannelId.value,
                              ml1Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[0]
                                      .id
                                      .toString() ??
                                  '',
                              ml1Ans: mitController.answerList[0].value,
                              ml1Img: mitController.argDataList[0],
                              ml2Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[1]
                                      .id
                                      .toString() ??
                                  '',
                              ml2Ans: mitController.answerList[1].value,
                              ml2Img: mitController.argDataList[1],
                              ml3Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[2]
                                      .id
                                      .toString() ??
                                  '',
                              ml3Ans: mitController.answerList[2].value,
                              ml3Img: mitController.argDataList[2],
                              isApproved1: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '0'
                                  ? '1'
                                  : '0',
                              isApproved2: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '1'
                                  ? '1'
                                  : '0',
                              isApproved3: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '2'
                                  ? '1'
                                  : '0',
                              isApproved4: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '3'
                                  ? '1'
                                  : '0',
                              isApproved5: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '4'
                                  ? '1'
                                  : '0',
                              createdAt:
                                  DateTime.now().toString().split('.').first,
                              isSynced: false,
                              userId: AppSharedPreference.getRlId.toString(),
                            );

                            await mitController.addOutlet(newOutlet);
                          } else if (mitController.answerList.length == 4) {
                            log('5');

                            final newOutlet = Outlet(
                              orderId: widget.isEdit ? widget.id : '',
                              outletName: mitController.outletNameCon.text,
                              channelName: mitController.selectChannel.value,
                              channelId: mitController.selectChannelId.value,
                              ml1Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[0]
                                      .id
                                      .toString() ??
                                  '',
                              ml1Ans: mitController.answerList[0].value,
                              ml1Img: mitController.argDataList[0],
                              ml2Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[1]
                                      .id
                                      .toString() ??
                                  '',
                              ml2Ans: mitController.answerList[1].value,
                              ml2Img: mitController.argDataList[1],
                              ml3Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[2]
                                      .id
                                      .toString() ??
                                  '',
                              ml3Ans: mitController.answerList[2].value,
                              ml3Img: mitController.argDataList[2],
                              ml4Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[3]
                                      .id
                                      .toString() ??
                                  '',
                              ml4Ans: mitController.answerList[3].value,
                              ml4Img: mitController.argDataList[3],
                              isApproved1: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '0'
                                  ? '1'
                                  : '0',
                              isApproved2: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '1'
                                  ? '1'
                                  : '0',
                              isApproved3: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '2'
                                  ? '1'
                                  : '0',
                              isApproved4: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '3'
                                  ? '1'
                                  : '0',
                              isApproved5: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '4'
                                  ? '1'
                                  : '0',
                              createdAt:
                                  DateTime.now().toString().split('.').first,
                              isSynced: false,
                              userId: AppSharedPreference.getRlId.toString(),
                            );
                            await mitController.addOutlet(newOutlet);
                          } else if (mitController.answerList.length == 5) {
                            log('6');

                            final newOutlet = Outlet(
                              orderId: widget.isEdit ? widget.id : '',
                              outletName: mitController.outletNameCon.text,
                              channelName: mitController.selectChannel.value,
                              channelId: mitController.selectChannelId.value,
                              ml1Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[0]
                                      .id
                                      .toString() ??
                                  '',
                              ml1Ans: mitController.answerList[0].value,
                              ml1Img: mitController.argDataList[0],
                              ml2Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[1]
                                      .id
                                      .toString() ??
                                  '',
                              ml2Ans: mitController.answerList[1].value,
                              ml2Img: mitController.argDataList[1],
                              ml3Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[2]
                                      .id
                                      .toString() ??
                                  '',
                              ml3Ans: mitController.answerList[2].value,
                              ml3Img: mitController.argDataList[2],
                              ml4Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[3]
                                      .id
                                      .toString() ??
                                  '',
                              ml4Ans: mitController.answerList[3].value,
                              ml4Img: mitController.argDataList[3],
                              ml5Que: mitController
                                      .channelDataModel
                                      .value
                                      .data?[mitController.channelIndex.value]
                                      .milestones?[4]
                                      .id
                                      .toString() ??
                                  '',
                              ml5Ans: mitController.answerList[4].value,
                              ml5Img: mitController.argDataList[4],
                              isApproved1: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '0'
                                  ? '1'
                                  : '0',
                              isApproved2: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '1'
                                  ? '1'
                                  : '0',
                              isApproved3: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '2'
                                  ? '1'
                                  : '0',
                              isApproved4: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '3'
                                  ? '1'
                                  : '0',
                              isApproved5: mitController.imageSelected.value
                                          .split('+')
                                          .first ==
                                      '4'
                                  ? '1'
                                  : '0',
                              createdAt:
                                  DateTime.now().toString().split('.').first,
                              isSynced: false,
                              userId: AppSharedPreference.getRlId.toString(),
                            );
                            await mitController.addOutlet(newOutlet);
                          }
                          log('7');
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
                      if (mitController.selectChannelId.value.isNotEmpty &&
                          mitController.channelIndex.value != -1)
                        Container(
                          height: screenHeight * 0.46,
                          width: screenWidth * 0.9,
                          child: Swiper(
                            controller: _swiperController,
                            itemCount: mitController
                                    .channelDataModel
                                    .value
                                    .data?[mitController.channelIndex.value]
                                    .milestones
                                    ?.length ??
                                0,
                            index: currentPage,
                            onIndexChanged: (int index) {
                              setState(() {
                                // Flip the new card
                                isExpand?[currentPage] =
                                    false; // Reset previous card
                                currentPage = index;
                                isExpand?[currentPage] = false; // Flip new card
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
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones?[index];
                              var itemCount = mitController
                                  .channelDataModel
                                  .value
                                  .data?[mitController.channelIndex.value]
                                  .milestones
                                  ?.length;
                              return FlipCard(
                                isExpanded: isExpand?[index] ?? false,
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
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            30)),
                                                foregroundDecoration:
                                                    BoxDecoration(
                                                  image: DecorationImage(
                                                    image: NetworkImage(
                                                        data?.image ?? ''),
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            // Spacer(),
                                            Container(
                                              height: screenHeight * 0.45,
                                              width: screenWidth * 0.033,
                                              color: (mitController
                                                          .answerList[index]
                                                          .value
                                                          .isNotEmpty &&
                                                      mitController
                                                          .argDataList[index]
                                                          .isNotEmpty)
                                                  ? getRandomColorForIndex(
                                                      index, [
                                                      AppColors.green
                                                          .withOpacity(0.6),
                                                      AppColors.green
                                                          .withOpacity(
                                                        0.5,
                                                      ),
                                                      AppColors.green
                                                          .withOpacity(0.4)
                                                    ])
                                                  : getRandomColorForIndex(
                                                      index, [
                                                      AppColors.red
                                                          .withOpacity(0.6),
                                                      AppColors.red
                                                          .withOpacity(0.5),
                                                      AppColors.red
                                                          .withOpacity(0.4)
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
                                              isExpand?[index] = true;
                                            });
                                          },
                                          child: Container(
                                            height: screenHeight * 1,
                                            width: screenWidth * 0.9,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  AppColors.blackTF
                                                      .withOpacity(0),
                                                  AppColors.blackTF
                                                      .withOpacity(0),
                                                  AppColors.blackTF
                                                      .withOpacity(0),
                                                  AppColors.blackTF
                                                      .withOpacity(0),
                                                  AppColors.blackTF
                                                      .withOpacity(0),
                                                  AppColors.blackTF
                                                      .withOpacity(0),
                                                  AppColors.blackTF
                                                      .withOpacity(1),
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
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                AppText(
                                                  text: 'Task ${index + 1}',
                                                  color: AppColors.white,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 30.dp,
                                                ),
                                                AppText(
                                                  text: 'Tap to view',
                                                  fontSize: 15.dp,
                                                  color: AppColors.white,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ],
                                            ),
                                            Spacer(),
                                            GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  isExpand?[index] = true;
                                                });
                                              },
                                              child: Container(
                                                  padding: EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: AppColors.black
                                                            .withOpacity(0.2),
                                                        offset: Offset(0, 2),
                                                        spreadRadius: 3,
                                                        blurRadius: 2,
                                                      ),
                                                    ],
                                                  ),
                                                  child: IconWidget(
                                                      image: IconsAsset
                                                          .arrowSpread)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                backWidget: Container(
                                  margin: EdgeInsets.all(2),
                                  height: screenHeight * 0.45,
                                  width: screenWidth * 0.9,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: (mitController.answerList[index]
                                                    .value.isNotEmpty &&
                                                mitController.argDataList[index]
                                                    .isNotEmpty)
                                            ? AppColors.green
                                            : AppColors.red),
                                  ),
                                  padding: EdgeInsets.all(15),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          AppText(
                                            text: "Task ${index + 1}",
                                            color: AppColors.red,
                                            fontSize: 20.dp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: AppString.aBeeZeeFont,
                                          ),
                                          AppText(
                                            text: " of ${itemCount}",
                                            color: AppColors.grey,
                                            fontSize: 14.dp,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: AppString.aBeeZeeFont,
                                          ),
                                          Spacer(),
                                          GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                isExpand?[index] = false;
                                              });
                                            },
                                            child: SvgPicture.asset(
                                                "assets/icons/cancel.svg"),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 5),
                                      AppText(
                                        text: data?.title ?? "",
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14.dp,
                                        color: AppColors.bottomTextColor,
                                      ),
                                      SizedBox(height: 5),
                                      Row(
                                        children: [
                                          if (data?.link != null)
                                            MyRippleEffectWidget(
                                              onTap: () async =>
                                                  await launchURL(
                                                      data?.link ?? ''),
                                              child: const AppText(
                                                text: 'link',
                                                fontSize: 14,
                                                color: Colors.blue,
                                                fontWeight: FontWeight.w600,
                                                decoration:
                                                    TextDecoration.underline,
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
                                      SizedBox(height: 5),
                                      ...List.generate(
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
                                            onDoubleTap: () {
                                              mitController
                                                  .answerList[index].value = '';
                                              Get.forceAppUpdate();
                                            },
                                          );
                                        },
                                      ),
                                      Spacer(),
                                      Row(
                                        children: [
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
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Stack(
                                                  fit: StackFit.expand,
                                                  children: [
                                                    Opacity(
                                                      opacity: 0.8,
                                                      child:
                                                          squareNetworkCacheImgWidget(
                                                        radius: 10,
                                                        imageUrl:
                                                            data?.image ?? '',
                                                        fit: BoxFit.cover,
                                                        errorWidget:
                                                            (p0, p1, p2) =>
                                                                squareFileImage(
                                                          imageUrl:
                                                              data?.image ?? '',
                                                          radius: 8,
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              30.0),
                                                      child: SvgPicture.asset(
                                                        IconsAsset.expand1,
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Expanded(
                                            child: Container(
                                              height: screenHeight * 0.12,
                                              child: takeAPhotoRow(
                                                data: data,
                                                takeAPhotoOnTap: () async {
                                                  Get.to(() =>
                                                      FaceDetectCameraScreen(
                                                          index: index));
                                                },
                                                argData: mitController
                                                    .argDataList[index],
                                                clearFile: () {
                                                  mitController
                                                      .argDataList[index]
                                                      .clear();
                                                  Get.forceAppUpdate();
                                                },
                                                noFileChosenOnTap: () {
                                                  if (mitController
                                                      .argDataList[index]
                                                      .isNotEmpty) {
                                                    Get.dialog(
                                                      FullScreenImageViewer(
                                                        imageUrl: mitController
                                                                    .argDataList[
                                                                index][0] ??
                                                            '',
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 4),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(left: 25),
                                            child: AppText(
                                              text: AppString().referenceImage,
                                              fontSize: 8.dp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.grey,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(right: 25),
                                            child: MyRippleEffectWidget(
                                              onTap: (){
                                                mitController.argDataList[index].clear();
                                                Get.to(() => FaceDetectCameraScreen(index: index));
                                              },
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
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 15,
                                      ),
                                      Center(
                                        child: AppText(
                                          text: (mitController.answerList[index]
                                                      .value.isNotEmpty &&
                                                  mitController
                                                      .argDataList[index]
                                                      .isNotEmpty)
                                              ? AppString()
                                                  .completed1
                                                  .toUpperCase()
                                              : AppString()
                                                  .inCompleted
                                                  .toUpperCase(),
                                          color: (mitController
                                                      .answerList[index]
                                                      .value
                                                      .isNotEmpty &&
                                                  mitController
                                                      .argDataList[index]
                                                      .isNotEmpty)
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
                      Spacer(),
                      Center(
                          child: AppText(
                        text: "Tasks",
                        color: AppColors.black,
                        fontWeight: FontWeight.w600,
                      )),
                      SizedBox(
                        height: 5,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                              onTap: () {
                                _swiperController.previous();

                                isExpand?.clear();
                                List.generate(
                                    mitController
                                            .channelDataModel
                                            .value
                                            .data?[mitController
                                                .channelIndex.value]
                                            .milestones
                                            ?.length ??
                                        0,
                                    ((index) => isExpand?.add(false)));

                                setState(() {});
                              },
                              child: const Icon(
                                Icons.arrow_back_ios,
                                color: AppColors.redColor,
                                size: 16,
                              )),
                          Center(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: SizedBox(
                                width: screenWidth /
                                    (widget.submittedAns != null
                                        ? widget.submittedAns?.length ?? 0
                                        : mitController
                                                .channelDataModel
                                                .value
                                                .data?[mitController
                                                    .channelIndex.value]
                                                .milestones
                                                ?.length ??
                                            0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    ...List.generate(
                                        widget.submittedAns != null
                                            ? widget.submittedAns?.length ?? 0
                                            : mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones
                                                    ?.length ??
                                                0, (index) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: TweenAnimationBuilder<double>(
                                          duration:
                                              const Duration(milliseconds: 300),
                                          tween: Tween<double>(
                                            begin: 1.0,
                                            end: index == currentPage
                                                ? 1.3
                                                : 1.0,
                                          ),
                                          builder: (context, scale, child) {
                                            return Transform.scale(
                                              scale: scale,
                                              child: Container(
                                                width: index == currentPage
                                                    ? 25
                                                    : 22,
                                                height: index == currentPage
                                                    ? 25
                                                    : 22,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: (mitController
                                                              .answerList[index]
                                                              .value
                                                              .isNotEmpty &&
                                                          mitController
                                                              .argDataList[
                                                                  index]
                                                              .isNotEmpty)
                                                      ? Colors.green
                                                      : Colors.grey.shade300,
                                                ),
                                                child: Center(
                                                  child: Icon(
                                                    (mitController
                                                                .answerList[
                                                                    index]
                                                                .value
                                                                .isNotEmpty &&
                                                            mitController
                                                                .argDataList[
                                                                    index]
                                                                .isNotEmpty)
                                                        ? Icons.check
                                                        : Icons.close,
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
                                  ],
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                              onTap: () {
                                _swiperController.next();
                                print("object ${_swiperController.index}");

                                isExpand?.clear();
                                List.generate(
                                    mitController
                                            .channelDataModel
                                            .value
                                            .data?[mitController
                                                .channelIndex.value]
                                            .milestones
                                            ?.length ??
                                        0,
                                    ((index) => isExpand?.add(false)));
                                setState(() {});
                              },
                              child: Icon(Icons.arrow_forward_ios,
                                  color: AppColors.redColor, size: 16)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: ElevatedButton(
                          onPressed: mitController.isSubmitLoading.value
                              ? () {}
                              : () async {
                                  if (mitController.outletNameCon.text
                                      .trim()
                                      .isEmpty) {
                                    AppSnackBar.showSnackBar(
                                      title: 'Error',
                                      message: 'Please add outlet name',
                                    );
                                  } else if (!RegExp(r'^[a-zA-Z0-9\s]+$')
                                      .hasMatch(
                                          mitController.outletNameCon.text)) {
                                    AppSnackBar.showSnackBar(
                                      title: 'Error',
                                      message:
                                          'Only letters, numbers, and spaces are allowed',
                                    );
                                  } else if (mitController
                                          .selectChannel.value.isEmpty ||
                                      mitController
                                          .selectChannelId.value.isEmpty) {
                                    AppSnackBar.showSnackBar(
                                      title: 'Error',
                                      message: 'Please select channel',
                                    );
                                  } else {
                                    log('answer length ${mitController.answerList.length}');
                                    log('0');
                                    bool answerListValidation = mitController
                                        .answerList
                                        .any((item) => item.isNotEmpty);
                                    bool allAnswerListFilledUpValidation =
                                        mitController.answerList
                                            .any((item) => item.isEmpty);
                                    bool imageListValidation = mitController
                                        .argDataList
                                        .any((item) => item.isNotEmpty);

                                    if (!answerListValidation) {
                                      AppSnackBar.showSnackBar(
                                        title: 'Error',
                                        message:
                                            'Please answer at least one question',
                                      );
                                    } else {
                                      log('1');

                                      if (!imageListValidation &&
                                          !allAnswerListFilledUpValidation) {
                                        AppSnackBar.showSnackBar(
                                          title: 'Error',
                                          message:
                                              'Please upload at least one image',
                                        );
                                        log('2');
                                      } else {
                                        log('3');

                                        if (mitController.answerList.length ==
                                            3) {
                                          log('4');

                                          final newOutlet = Outlet(
                                            orderId:
                                                widget.isEdit ? widget.id : '',
                                            outletName: mitController
                                                .outletNameCon.text,
                                            channelName: mitController
                                                .selectChannel.value,
                                            channelId: mitController
                                                .selectChannelId.value,
                                            ml1Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[0]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml1Ans: mitController
                                                .answerList[0].value,
                                            ml1Img:
                                                mitController.argDataList[0],
                                            ml2Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[1]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml2Ans: mitController
                                                .answerList[1].value,
                                            ml2Img:
                                                mitController.argDataList[1],
                                            ml3Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[2]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml3Ans: mitController
                                                .answerList[2].value,
                                            ml3Img:
                                                mitController.argDataList[2],
                                            isApproved1: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '0'
                                                ? '1'
                                                : '0',
                                            isApproved2: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '1'
                                                ? '1'
                                                : '0',
                                            isApproved3: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '2'
                                                ? '1'
                                                : '0',
                                            isApproved4: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '3'
                                                ? '1'
                                                : '0',
                                            isApproved5: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '4'
                                                ? '1'
                                                : '0',
                                            createdAt: DateTime.now()
                                                .toString()
                                                .split('.')
                                                .first,
                                            isSynced: false,
                                            userId: AppSharedPreference.getRlId
                                                .toString(),
                                          );

                                          await mitController
                                              .addOutlet(newOutlet);
                                        } else if (mitController
                                                .answerList.length ==
                                            4) {
                                          log('5');

                                          final newOutlet = Outlet(
                                            orderId:
                                                widget.isEdit ? widget.id : '',
                                            outletName: mitController
                                                .outletNameCon.text,
                                            channelName: mitController
                                                .selectChannel.value,
                                            channelId: mitController
                                                .selectChannelId.value,
                                            ml1Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[0]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml1Ans: mitController
                                                .answerList[0].value,
                                            ml1Img:
                                                mitController.argDataList[0],
                                            ml2Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[1]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml2Ans: mitController
                                                .answerList[1].value,
                                            ml2Img:
                                                mitController.argDataList[1],
                                            ml3Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[2]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml3Ans: mitController
                                                .answerList[2].value,
                                            ml3Img:
                                                mitController.argDataList[2],
                                            ml4Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[3]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml4Ans: mitController
                                                .answerList[3].value,
                                            ml4Img:
                                                mitController.argDataList[3],
                                            isApproved1: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '0'
                                                ? '1'
                                                : '0',
                                            isApproved2: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '1'
                                                ? '1'
                                                : '0',
                                            isApproved3: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '2'
                                                ? '1'
                                                : '0',
                                            isApproved4: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '3'
                                                ? '1'
                                                : '0',
                                            isApproved5: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '4'
                                                ? '1'
                                                : '0',
                                            createdAt: DateTime.now()
                                                .toString()
                                                .split('.')
                                                .first,
                                            isSynced: false,
                                            userId: AppSharedPreference.getRlId
                                                .toString(),
                                          );
                                          await mitController
                                              .addOutlet(newOutlet);
                                        } else if (mitController
                                                .answerList.length ==
                                            5) {
                                          log('6');

                                          final newOutlet = Outlet(
                                            orderId:
                                                widget.isEdit ? widget.id : '',
                                            outletName: mitController
                                                .outletNameCon.text,
                                            channelName: mitController
                                                .selectChannel.value,
                                            channelId: mitController
                                                .selectChannelId.value,
                                            ml1Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[0]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml1Ans: mitController
                                                .answerList[0].value,
                                            ml1Img:
                                                mitController.argDataList[0],
                                            ml2Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[1]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml2Ans: mitController
                                                .answerList[1].value,
                                            ml2Img:
                                                mitController.argDataList[1],
                                            ml3Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[2]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml3Ans: mitController
                                                .answerList[2].value,
                                            ml3Img:
                                                mitController.argDataList[2],
                                            ml4Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[3]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml4Ans: mitController
                                                .answerList[3].value,
                                            ml4Img:
                                                mitController.argDataList[3],
                                            ml5Que: mitController
                                                    .channelDataModel
                                                    .value
                                                    .data?[mitController
                                                        .channelIndex.value]
                                                    .milestones?[4]
                                                    .id
                                                    .toString() ??
                                                '',
                                            ml5Ans: mitController
                                                .answerList[4].value,
                                            ml5Img:
                                                mitController.argDataList[4],
                                            isApproved1: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '0'
                                                ? '1'
                                                : '0',
                                            isApproved2: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '1'
                                                ? '1'
                                                : '0',
                                            isApproved3: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '2'
                                                ? '1'
                                                : '0',
                                            isApproved4: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '3'
                                                ? '1'
                                                : '0',
                                            isApproved5: mitController
                                                        .imageSelected.value
                                                        .split('+')
                                                        .first ==
                                                    '4'
                                                ? '1'
                                                : '0',
                                            createdAt: DateTime.now()
                                                .toString()
                                                .split('.')
                                                .first,
                                            isSynced: false,
                                            userId: AppSharedPreference.getRlId
                                                .toString(),
                                          );
                                          await mitController
                                              .addOutlet(newOutlet);
                                        }
                                        log('7');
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
                              text: mitController.isSubmitLoading.value
                                  ? 'Loading...'
                                  : "Submit",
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
              onTap: () {
                argData.removeAt(0);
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
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.red, width: 2),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected.value
                        ? AppColors.red.withOpacity(0.7)
                        : AppColors.transparent,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            AppText(
              text: title,
              fontWeight: FontWeight.w400,
              fontSize: 15.dp,
              color: AppColors.lightTextColor,
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}

class FlipCard extends StatefulWidget {
  final bool isExpanded;
  final Widget frontWidget;
  final Widget backWidget;

  FlipCard({
    required this.isExpanded,
    required this.frontWidget,
    required this.backWidget,
  });

  @override
  _FlipCardState createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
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
        duration: Duration(milliseconds: 500),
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
