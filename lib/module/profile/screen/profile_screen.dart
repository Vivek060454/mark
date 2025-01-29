import 'dart:io';

import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../helper/snackbar_helper.dart';
import '../../../model/ou_model.dart';
import '../../../widgets/icon_widget.dart';
import '../../home/controller/home_controller.dart';
import '../../home/widget/crate_post_widget.dart';
import '../../home/widget/home_summary_detail_widget.dart';
import '../../home/widget/menu_option_widget.dart';
import '../../select_language_and_avatar/controller/select_language_and_avatar_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileController profileController = Get.find();
  final SelectLanguageAndAvatarController selectLanguageAndAvatarController = Get.find();
  final HomeController homeController = Get.find();

  final GlobalKey appBarKey = GlobalKey();
  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';
  late CrispConfig config;

  @override
  void initState() {
    super.initState();
    config = CrispConfig(
      websiteID: websiteID,
      user: User(
        email: AppSharedPreference.getEmail,
        nickName: AppSharedPreference.getUserName,
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
  }

  apiCall() async {
    await profileController.getUserProfileApi(updateOtherData: true);
  }

  void showLogoutBottomSheet(BuildContext context, VoidCallback onConfirm) {
    showModalBottomSheet(
      backgroundColor: AppColors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                      onTap: () => Navigator.pop(context), child: Image.asset('assets/icons/cancel.png'))),
              const SizedBox(height: 20),
              AppText(
                text: "Are you sure you want to\nlog out?",
                fontSize: 18.dp,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Close the bottom sheet
                      onConfirm();
                    },
                    child: AppText(
                      text: "Confirm Logout",
                      fontSize: 16.dp,
                      color: AppColors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.056,
                    width: MediaQuery.sizeOf(context).width / 2.7,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.red,
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: AppText(
                        text: "Cancel",
                        fontSize: 16.dp,
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showImageSourceOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(
                Icons.photo_library,
                color: AppColors.redGradient1,
              ),
              title: const AppText(text: AppString.gallery),
              onTap: () {
                Navigator.pop(context);
                selectLanguageAndAvatarController.pickProfileImage(ImageSource.gallery, callApi: true);
              },
            ),
            ListTile(
              leading: Icon(
                Icons.camera_alt,
                color: AppColors.redGradient1,
              ),
              title: const AppText(text: AppString.camera),
              onTap: () {
                Navigator.pop(context);
                selectLanguageAndAvatarController.pickProfileImage(ImageSource.camera, callApi: true);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.cancel),
              title: const AppText(text: AppString.cancel),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            key: appBarKey,
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            leadingWidth: MediaQuery.of(context).size.width * 0.15,
            title: const Center(
              child: HomeScoreCardDetail(
                animatedContainer: true,
              ),
            ),
            leading: AppSharedPreference.getRoleId == 2
                ? const SizedBox()
                : MyRippleEffectWidget(
                    onTap: () {
                      if (AppSharedPreference.getRoleId == 2) {
                        AppSnackBar.showSnackBar(
                          title: 'Error',
                          backgroundColor: AppColors.red,
                          message: "You don't have an access",
                        );
                        return;
                      }
                      homeController.caption.clear();
                      homeController.mediaFiles.clear();
                      showDialog(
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
                    child: IconWidget(
                      padding: const EdgeInsets.all(4),
                      image: IconsAsset.editCircle,
                      height: 24.dp,
                      width: 24.dp,
                    ),
                  ),
          ),
        ),
      ),
      body: Obx(
        () => SingleChildScrollView(
          child: SafeArea(
            child: profileController.isProfileLoading.value
                ? SizedBox(
                    height: 80.h,
                    child: loadingWidget(),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.dp),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Center(
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(130),
                                    child: selectLanguageAndAvatarController.imagePath.value.isNotEmpty
                                        ? Image.file(
                                            File(selectLanguageAndAvatarController.imagePath.value),
                                            height: 130.dp,
                                            width: 130.dp,
                                            fit: BoxFit.cover,
                                          )
                                        : roundNetworkCacheImgWidget(
                                            imageUrl: AppSharedPreference.getOnlineProfileImage ?? '',
                                            height: 130.dp,
                                            width: 130.dp,
                                            errorWidget: (p0, p1, p2) => Image.file(
                                              File(AppSharedPreference.getOfflineProfileImage ?? ''),
                                              height: 130.dp,
                                              width: 130.dp,
                                            ),
                                          ),
                                  ),
                                  Positioned(
                                    bottom: 8,
                                    right: 8,
                                    child: GestureDetector(
                                      onTap: _showImageSourceOptions,
                                      child: Container(
                                        height: 36,
                                        width: 36,
                                        decoration: BoxDecoration(
                                          color: AppColors.red,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: AppColors.red, width: 2),
                                        ),
                                        child: const Icon(
                                          Icons.edit,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 2.h),
                            SizedBox(
                              width: 90.w,
                              child: Center(
                                child: AppText(
                                  text: AppSharedPreference.getUserName ?? '',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 19.dp,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  fontFamily: AppString.tcccFontFamilyName,
                                  color: AppColors.blackTabHeading,
                                ),
                              ),
                            ),
                            SizedBox(height: 6.dp),
                            SizedBox(
                              width: 90.w,
                              child: Center(
                                child: AppText(
                                  text: AppSharedPreference.getEmail ?? '',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15.dp,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  color: AppColors.grey,
                                ),
                              ),
                            ),
                            SizedBox(height: 6.dp),
                            SizedBox(
                              width: 90.w,
                              child: Center(
                                child: AppText(
                                  text:
                                      "+${AppSharedPreference.getPhoneCode ?? ''} ${AppSharedPreference.getMobileNumber ?? ''}",
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.dp,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  color: AppColors.grey,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // SizedBox(height: 3.h),
                        // Center(
                        //   child: CustomButton(
                        //     onTap: () {
                        //       Get.toNamed(Routes.editProfileScreen);
                        //     },
                        //     text: AppString.edit,
                        //     width: 50.w,
                        //     height: 42.dp,
                        //   ),
                        // ),
                        SizedBox(height: 2.h),
                        Container(
                          height: 36.dp,
                          width: MediaQuery.of(context).size.width * 0.4,
                          margin: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 0),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 0),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.primaryColor1,width: 2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<OuList>(
                              isExpanded: true,
                              value: homeController
                                  .selectedOu.value.isNotEmpty
                                  ? homeController.ouModel.value.data
                                  ?.firstWhere(
                                    (ou) =>
                                ou.acronyms ==
                                    homeController.selectedOu.value,
                                orElse: () => OuList(),
                              )
                                  : null,
                              hint: AppText(
                                text: AppSharedPreference.getOuShortName ??
                                    '',
                                fontWeight: FontWeight.w600,
                                fontSize: 12.dp,
                                color: AppColors.black,
                              ),
                              icon: const Icon(Icons.arrow_drop_down),
                              onChanged: (OuList? newValue) {
                                homeController.selectedOu.value =
                                    newValue?.acronyms ?? "";
                                if (newValue != null) {
                                  homeController.getScoreCardController(
                                      newValue.id ?? 0, newValue.acronyms);

                                  homeController.ouChangeController(id:  newValue.id ?? 0);
                                  // homeController.getOuApi(); // Call the API with the selected OU if necessary
                                }
                              },
                              items: homeController.ouModel.value.data
                                  ?.map<DropdownMenuItem<OuList>>(
                                      (OuList ou) {
                                    return DropdownMenuItem<OuList>(
                                      value: ou,
                                      child: Row(
                                        children: [
                                          Center(
                                            child: ClipRRect(
                                              borderRadius:
                                              BorderRadius.circular(
                                                  130.dp),
                                              child:
                                              squareNetworkCacheImgWidget(
                                                imageUrl: ou.image ?? '',
                                                height: 16.dp,
                                                width: 16.dp,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 4.dp),
                                          AppText(
                                            text: ou.acronyms ?? '',
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12.dp,
                                            color: AppColors.black,
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList() ??
                                  [], // Provide an empty list if data is null
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        menuOption(
                          onTap: () {
                            profileController.policy.value =
                                'https://uat.ko-mark.com/mark-front/masters/terms-and-conditions';
                            profileController.policyName.value = 'Terms and condition';
                            Get.toNamed(Routes.privacyPolicyScreen);
                          },
                          title: AppString.tnc,
                          imagePath: IconsAsset.setting,
                        ),
                        SizedBox(height: 8.dp),
                        menuOption(
                          onTap: () {
                            profileController.policy.value =
                                'https://uat.ko-mark.com/mark-front/masters/privacy-policy';
                            profileController.policyName.value = 'Privacy Policy';

                            Get.toNamed(Routes.privacyPolicyScreen);
                          },
                          title: AppString.privacyPolicyCaps,
                          imagePath: IconsAsset.privacy,
                        ),
                        SizedBox(height: 8.dp),
                        menuOption(
                          onTap: () {
                            profileController.policy.value =
                                'https://uat.ko-mark.com/mark-front/masters/privacy-policy';
                            profileController.policyName.value = 'Disclaimer';

                            Get.toNamed(Routes.privacyPolicyScreen);
                          },
                          title: AppString.disclaimer,
                          imagePath: IconsAsset.user,
                        ),
                        SizedBox(height: 8.dp),
                        menuOption(
                          onTap: () async {
                            await FlutterCrispChat.openCrispChat(config: config);
                          },
                          title: AppString.support,
                          imagePath: IconsAsset.support,
                        ),
                        SizedBox(height: 8.dp),
                        menuOption(
                          onTap: profileController.isLogOutLoading.value
                              ? () {}
                              : () {
                                  showLogoutBottomSheet(context, () async {
                                    await profileController.logOutApi();
                                  });
                                },
                          title: AppString.logout,
                          imagePath: IconsAsset.logout,
                        ),

                        SizedBox(height: 30.dp),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget menuOption({
    required String imagePath,
    required String title,
    required void Function()? onTap,
  }) {
    return MyRippleEffectWidget(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Image.asset(
              imagePath,
              scale: 4,
            ),
            const SizedBox(width: 18),
            AppText(
              text: title,
              fontWeight: FontWeight.w400,
              fontSize: 14.dp,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              color: AppColors.blackTabHeading,
            ),
          ],
        ),
      ),
    );
  }
} // Center(
//   child: QrImageView(
//     data: (AppSharedPreference.getUserId ?? 0).toString(),
//     version: QrVersions.auto,
//     size: 250.0,
//   ),
// ),
