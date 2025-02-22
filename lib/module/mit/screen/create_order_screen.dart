import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/save_offline_image.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/edit_channel_data_model.dart';
import 'package:mark_app/module/mit/screen/mit_task_form_screen_v2.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_textfield.dart';

import '../../../model/id_name_model.dart';
import '../../../widgets/loading_widget.dart';
import '../controller/mit_controller.dart';

class CreateOrderScreen extends StatefulWidget {
  final bool isEdit;
  final bool callApi;

  const CreateOrderScreen({super.key, required this.isEdit, this.callApi = true});

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  final MitController mitController = Get.find();

  @override
  void initState() {
    super.initState();
    if (widget.isEdit) {
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
    }
  }

  apiCall() async {
    if (mitController.isChannelApiCalled.value == false && widget.callApi) {
      mitController.clearCons();
      await mitController.getChannelDataApi();
      mitController.isChannelApiCalled.value = true;
    }
  }

  getEditApiCall({bool? isEdit}) async {
    mitController.isLoadingImages.value = true;
    mitController.clearCons(isEdit: isEdit);
    // await mitController.getEditFormDataApi(widget.id ?? '');
    mitController.answerList.clear();
    mitController.argDataList.clear();
    mitController.beforeImageList.clear();
    mitController.isExpand?.clear();

    if (mitController.editFormDataModel.value.data != null) {
      final data = mitController.editFormDataModel.value.orders!;
      if (isEdit != true) {
        mitController.outletNameCon.text = data.outletName ?? '';
      }
      mitController.selectChannel.value = data.channelName ?? '';
      mitController.selectChannelId.value = data.channelId.toString() ?? '';
      mitController.channelIndex.value =
          mitController.channelDataModel.value.data?.indexWhere((channel) => channel.id == data.channelId) ?? -1;
      final milestones = mitController.editFormDataModel.value.data?.milestones ?? [];
      final orderTasks = data.ordertask ?? [];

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
        } else {
          mitController.answerList[milestones.indexOf(milestone)].value = '';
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

      // setState(() {});
      // print('mitController.argDataList -- ${mitController.argDataList}');
      // print('mitController.selectChannelId.value -- ${mitController.channelIndex.value}');
      // print('mitController.selectChannelId.value -- ${mitController.channelDataModel.value.data?[mitController.channelIndex.value].milestones}');
    }
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Obx(
        () => mitController.isChannelLoading.value
            ? SizedBox(
                height: MediaQuery.of(context).size.height / 2.4,
                child: loadingWidget(),
              )
            : (mitController.channelDataModel.value.data ?? []).isEmpty
                ? SizedBox(
                    height: MediaQuery.of(context).size.height / 2.4,
                    child: Center(
                      child: AppText(
                        text: AppString().noDataFound,
                        fontWeight: FontWeight.w400,
                        fontSize: 17.dp,
                        textAlign: TextAlign.center,
                        letterSpacing: 0.5,
                      ),
                    ),
                  )
                : Form(
                    key: _formKey,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.6,
                      ),
                      child: IntrinsicHeight(
                        child: Container(
                          decoration: const BoxDecoration(
                            color: AppColors.lightShadeGreyColor,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Align(
                                  alignment: Alignment.topRight,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 18.0),
                                    child: IconButton(
                                      onPressed: () {
                                        FocusScope.of(context).unfocus();
                                        Get.back();
                                      },
                                      icon: Icon(
                                        Icons.close,
                                        color: AppColors.redGradient1,
                                      ),
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Flexible(
                                      child: AppText(
                                        text: AppString().enterOutletName,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.blackTabHeading,
                                        fontFamily: AppString.tcccFontFamilyName,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                CustomTextField(
                                  controller: mitController.outletNameCon,
                                  textCapitalization: TextCapitalization.sentences,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return AppString().pleaseEnterOutlet;
                                    }
                                    if (!RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(value)) {
                                      return AppString().onlyNumberLetter;
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 20),
                                Row(
                                  children: [
                                    AppText(
                                      text: AppString().selectChannel,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.blackTabHeading,
                                      fontFamily: AppString.tcccFontFamilyName,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 3),
                                SizedBox(
                                  height: MediaQuery.sizeOf(context).height / 5,
                                  child: SingleChildScrollView(
                                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        mitController.channelList.isEmpty
                                            ? const Center(child: CircularProgressIndicator())
                                            : Wrap(
                                                spacing: 8,
                                                runSpacing: 8,
                                                children: mitController.channelList
                                                    .map(
                                                      (channel) => _buildChannelButton(channel),
                                                    )
                                                    .toList(),
                                              ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),

                                // Sticky Button at Bottom
                                Center(
                                  child: SizedBox(
                                    width: MediaQuery.sizeOf(context).width / 2,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.redColor,
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                      onPressed: () {
                                        if (_formKey.currentState!.validate()) {
                                          FocusScope.of(context).unfocus();
                                          if (mitController.selectChannelId.value.isNotEmpty &&
                                              mitController.channelIndex.value != -1) {
                                            if ((mitController.channelDataModel.value
                                                        .data?[mitController.channelIndex.value].milestones ??
                                                    [])
                                                .isNotEmpty) {
                                              if (widget.isEdit) {
                                                // Get.forceAppUpdate();
                                                mitController.currentTaskPage = 0;
                                                Get.back();

                                                if (mitController.editFormDataModel.value.orders!.channelId
                                                        .toString() ==
                                                    mitController.selectChannelId.value) {
                                                  getEditApiCall(isEdit: true);
                                                }
                                              } else {
                                                mitController.currentTaskPage = 0;
                                                Get.back();
                                                Get.to(TaskFormScreenV2(
                                                  isEdit: widget.isEdit,
                                                ));
                                              }
                                            } else {
                                              AppSnackBar.showSnackBar(
                                                title: AppString().errorWord,
                                                message: AppString().thereAreNoTasksAddedInThisChannelYet,
                                              );
                                            }
                                          } else if (mitController.selectChannel.value.isEmpty ||
                                              mitController.selectChannelId.value.isEmpty) {
                                            AppSnackBar.showSnackBar(
                                              title: AppString().errorWord,
                                              message: AppString().pleaseSelectChannel,
                                            );
                                          }
                                        }
                                      },
                                      child: AppText(
                                        text: AppString().moveToTask,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20.dp),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
      ),
    );
  }

  Widget _buildChannelButton(IdNamePair? val) {
    final bool isSelected = val?.name == mitController.selectChannel.value;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        foregroundColor: isSelected ? AppColors.white : AppColors.unselectedTextColor,
        backgroundColor: isSelected ? AppColors.selectedYellow : AppColors.outlineColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      onPressed: () async {
        FocusScope.of(context).unfocus();
        if (val != null) {
          mitController.selectChannel.value = val.name.toString();
          mitController.selectChannelId.value = val.id.toString();
          mitController.channelIndex.value =
              mitController.channelDataModel.value.data?.indexWhere((data) => data.id == val.id) ?? -1;
          mitController.answerList.clear();
          mitController.argDataList.clear();
          mitController.beforeImageList.clear();
          mitController.isExpand?.clear();

          for (var a
              in ((mitController.channelDataModel.value.data ?? [])[mitController.channelIndex.value].milestones ??
                  [])) {
            mitController.answerList.add(RxString(''));
            mitController.argDataList.add(<String>[].obs);
            mitController.beforeImageList.add(<String>[].obs);
            mitController.isExpand?.add(false);
          }
        } else {
          mitController.channelIndex.value = -1;
          mitController.selectChannel.value = '';
          mitController.selectChannelId.value = '';
          mitController.answerList.clear();
          mitController.argDataList.clear();
          mitController.beforeImageList.clear();
          mitController.isExpand?.clear();
        }
      },
      child: AppText(
        text: val?.name ?? '',
        color: isSelected ? AppColors.white : AppColors.grey,
      ),
    );
  }
}
