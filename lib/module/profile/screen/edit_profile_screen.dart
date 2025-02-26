import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/module/authentication/widget/login_textfield.dart';
import 'package:mark_app/module/home/controller/home_controller.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../widgets/icon_widget.dart';
import '../../home/widget/crate_post_widget.dart';
import '../../home/widget/home_summary_detail_widget.dart';
import '../../home/widget/menu_option_widget.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final ProfileController profileController = Get.find();
  final HomeController homeController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    profileController.nameCon.text = AppSharedPreference.getUserName ?? '';
    profileController.numberCon.text = AppSharedPreference.getMobileNumber ?? '';
    profileController.emailCon.text = AppSharedPreference.getEmail ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar:PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(

            elevation: 0,
            actions: const [
              MenuOption()
            ],
            backgroundColor: AppColors.white,
            leadingWidth: MediaQuery.of(context).size.width * 0.15,
            title:  const Center(
              child: HomeScoreCardDetail(
                animatedContainer: true,
              ),
            ),
            leading: MyRippleEffectWidget(
              onTap: () {
                homeController.caption.clear();
                homeController.mediaFiles.clear();
                showDialog(
                    barrierDismissible: false,

                    barrierColor: AppColors.black.withOpacity(0.8),
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(16.0),
                          ),
                          title:const DialogPost()

                      );
                    });
                // Get.toNamed(Routes.postGalleryScreen);

                // _showCreatePostBottomSheet(context);
              },
              child:  IconWidget(
                padding: const EdgeInsets.all(4),
                image: IconsAsset.editCircle,
                height: 24.dp,
                width: 24.dp,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5.h),
              Center(
                child: MyRippleEffectWidget(
                  onTap: () {
                    Get.toNamed(Routes.selectAvatarScreen, arguments: 'profile');
                  },
                  splashColor: AppColors.white,
                  child: Stack(
                    children: [
                      roundNetworkCacheImgWidget(
                        imageUrl: AppSharedPreference.getOnlineProfileImage ?? '',
                        height: 130.dp,
                        width: 130.dp,
                        errorWidget: (p0, p1, p2) => Image.file(
                          File(AppSharedPreference.getOfflineProfileImage ?? ''),
                          height: 130.dp,
                          width: 130.dp,
                        ),
                      ),
                      Positioned(
                        right: 10.dp,
                        bottom: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Image.asset(
                              IconsAsset.plus,
                              scale: 5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              Center(
                child: AppText(
                  text: AppString().tapToChangeAvatar,
                  fontSize: 14.dp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey,
                ),
              ),
              SizedBox(height: 5.h),
              AppText(
                text: AppString().enterName,
                fontSize: 14.dp,
                fontWeight: FontWeight.w400,
                color: AppColors.grey,
              ),
              const SizedBox(height: 6),
              LoginTextField(
                keyboardType: TextInputType.name,
                readOnly: true,
                showCursor: false,
                controller: profileController.nameCon,
              ),
              const SizedBox(height: 25),
              AppText(
                text: AppString().mobileNumberCaps,
                fontSize: 14.dp,
                fontWeight: FontWeight.w400,
                color: AppColors.grey,
              ),
              const SizedBox(height: 6),
              LoginTextField(
                keyboardType: TextInputType.phone,
                readOnly: true,
                showCursor: false,
                controller: profileController.numberCon,
                textInputFormatter: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
              ),
              const SizedBox(height: 25),
              AppText(
                text: AppString().enterEmail,
                fontSize: 14.dp,
                fontWeight: FontWeight.w400,
                color: AppColors.grey,
              ),
              const SizedBox(height: 6),
              LoginTextField(
                keyboardType: TextInputType.emailAddress,
                readOnly: true,
                showCursor: false,
                controller: profileController.emailCon,
              ),
              const Spacer(),
              // Center(
              //   child: CustomButton(
              //     onTap: () {},
              //     text: AppString.saveChanges,
              //     width: 70.w,
              //     height: 42.dp,
              //   ),
              // ),
              SizedBox(height: 5.h),
            ],
          ),
        ),
      ),
    );
  }
}
