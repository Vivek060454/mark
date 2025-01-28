import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/module/select_language_and_avatar/controller/select_language_and_avatar_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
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
  String? argument;
  late CrispConfig config;
  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    config = CrispConfig(
      websiteID: websiteID,
      user: User(
          // email: AppSharedPreference.getEmail,
          // nickName: AppSharedPreference.getUserName,
          ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
    argument = Get.arguments;
  }

  apiCall() async {
    await _avatarController.selectAvatarApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(
        () => SafeArea(
          child: _avatarController.isLoading.value
              ? loadingWidget()
              : Stack(
                children: [
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 5.h),
                          AppText(
                            text: AppString.selectYourFavoriteAvatar,
                            fontSize: 17.dp,
                            fontWeight: FontWeight.w400,
                            fontFamily: AppString.tcccFontFamilyName,
                            color: AppColors.blackTabHeading,
                          ),
                          SizedBox(height: 13.h),
                          Center(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 3,
                                  color: AppColors.redGradient1,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: roundNetworkCacheImgWidget(
                                height: 100,
                                width: 100,
                                imageUrl: _avatarController
                                        .avatarModel.value.data?[_avatarController.selectedAvatarIndex.value].image ??
                                    '',
                              ),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Align(
                            alignment: Alignment.center,
                            child: AppText(
                              text: AppString.upload,
                              fontSize: 14.dp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.redGradient1,
                            ),
                          ),
                          SizedBox(height: 14.h),

                          ///
                          Expanded(
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.dp),
                                child: GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    crossAxisSpacing: 20.dp,
                                    mainAxisSpacing: 8.dp,
                                  ),
                                  itemCount: _avatarController.avatarModel.value.data?.length ?? 0,
                                  itemBuilder: (context, index) => Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 3,
                                        color: _avatarController.selectedAvatarIndex.value == index
                                            ? AppColors.redGradient1
                                            : AppColors.transparent,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: MyRippleEffectWidget(
                                      borderRadius: 1000,
                                      splashColor: AppColors.black,
                                      onTap: () {
                                        _avatarController.selectedId.value =
                                            _avatarController.avatarModel.value.data?[index].id ?? 0;
                                        _avatarController.selectedAvatarIndex.value = index;
                                      },
                                      child: roundNetworkCacheImgWidget(
                                        height: 70,
                                        width: 70,
                                        imageUrl: _avatarController.avatarModel.value.data?[index].image ?? '',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              if ((argument ?? '') != 'profile')
                                MyRippleEffectWidget(
                                  onTap: () async {
                                    await FlutterCrispChat.openCrispChat(config: config);
                                  },
                                  borderRadius: 100,
                                  child: Image.asset(
                                    IconsAsset.chatIcon,
                                    scale: 5,
                                  ),
                                ),
                              Expanded(
                                child: CustomButtonWithNextIcon(
                                  onTap: _avatarController.isUploadLoading.value
                                      ? () {}
                                      : () async {
                                          if (_avatarController.selectedId.value == -1) {
                                            AppSnackBar.showSnackBar(message: 'Please select Avatar', title: 'Error');
                                          } else {
                                            await _avatarController.setUserAvatarController(
                                              avatarId: _avatarController.selectedId.value.toString(),
                                              fromWhere: argument ?? '',
                                            );
                                          }
                                        },
                                  text: _avatarController.isUploadLoading.value
                                      ? AppString.loading
                                      : ((argument ?? '') == 'profile')
                                          ? AppString.saveChanges
                                          : AppString.saveAndContinue,
                                  height: 42.dp,
                                ),
                              ),
                            ],
                          ),
                          if ((argument ?? '') == 'profile') const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  SvgPicture.asset(LineAsset.avatar),

                ],
              ),
        ),
      ),
    );
  }
}
