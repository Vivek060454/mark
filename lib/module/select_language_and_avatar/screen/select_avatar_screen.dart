import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/module/select_language_and_avatar/controller/select_language_and_avatar_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/custom_appBar.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

class SelectAvatarScreen extends StatefulWidget {
  const SelectAvatarScreen({super.key});

  @override
  State<SelectAvatarScreen> createState() => _SelectAvatarScreenState();
}

class _SelectAvatarScreenState extends State<SelectAvatarScreen> {
  final SelectLanguageAndAvatarController _avatarController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    apiCall();
  }

  apiCall() async {
    await _avatarController.selectAvatarApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: "Select Avatar",
        showProfile: false,
      ),
      body: Obx(
        () => SafeArea(
          child: _avatarController.isAvatarLoading.value
              ? loadingWidget()
              : Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.dp),
                  child: Column(
                    children: [
                      SizedBox(height: 20.dp),
                      Expanded(
                        child: Center(
                          child: Wrap(
                            // crossAxisAlignment: WrapCrossAlignment.center,
                            // runAlignment: WrapAlignment.spaceAround,
                            spacing: 40.dp,
                            runSpacing: 40.dp,
                            children: List.generate(
                              _avatarController.avatarModel.value.data?.length ?? 0,
                              (index) {
                                return Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      width: _avatarController.selectedId.value ==
                                              _avatarController.avatarModel.value.data?[index].id
                                          ? 3
                                          : 2,
                                      color: _avatarController.selectedId.value ==
                                              _avatarController.avatarModel.value.data?[index].id
                                          ? AppColors.primaryColor
                                          : AppColors.hintTextColor.withOpacity(0.4),
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: MyRippleEffectWidget(
                                    borderRadius: 1000,
                                    splashColor: AppColors.black,
                                    onTap: () {
                                      _avatarController.selectedId.value =
                                          _avatarController.avatarModel.value.data?[index].id ?? 0;
                                    },
                                    child: roundNetworkCacheImgWidget(
                                      height: 100,
                                      width: 100,
                                      imageUrl: _avatarController.avatarModel.value.data?[index].image ?? '',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20.dp),
                      CustomButton(
                        onTap: _avatarController.isUploadLoading.value
                            ? () {}
                            : () async {
                                if (_avatarController.selectedId.value == -1) {
                                  AppSnackBar.showSnackBar(message: 'Please select Avatar', title: 'Error');
                                } else {
                                  await _avatarController.setUserAvatarController(
                                    avatarId: _avatarController.selectedId.value.toString(),
                                  );
                                }
                              },
                        text: _avatarController.isUploadLoading.value ? 'Loading' : 'Select',
                        color: AppColors.primaryColor,
                      ),
                      SizedBox(height: 30.dp),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
