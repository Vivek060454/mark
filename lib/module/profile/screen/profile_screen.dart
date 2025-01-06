import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_appBar.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileController profileController = Get.find();
  final BottomNavController _bottomNavController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    apiCall();
  }

  apiCall() async {
    await profileController.getUserProfileApi(loading: profileController.isProfileApiCalled.value == 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: "Profile Screen",
        showProfile: false,
      ),
      body: Obx(
        () => SafeArea(
          child: profileController.isProfileLoading.value
              ? loadingWidget()
              : Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.dp),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.dp),
                      Row(
                        children: [
                          roundNetworkCacheImgWidget(
                            imageUrl: profileController.profileModel.value.user?.profileImage ?? '',
                          ),
                          SizedBox(width: 10.dp),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 68.w,
                                child: AppText(
                                  text: profileController.profileModel.value.user?.name ?? '',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 17.dp,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(height: 6.dp),
                              SizedBox(
                                width: 68.w,
                                child: AppText(
                                  text: profileController.profileModel.value.user?.email ??
                                      profileController.profileModel.value.user?.mobileNo ??
                                      '-',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.dp,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(height: 6.dp),
                              SizedBox(
                                width: 68.w,
                                child: AppText(
                                  text: profileController.profileModel.value.user?.mobileNo ?? '-',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.dp,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Spacer(),
                      Center(
                        child: QrImageView(
                          data: (AppSharedPreference.getUserId ?? 0).toString(),
                          version: QrVersions.auto,
                          size: 250.0,
                        ),
                      ),
                      const Spacer(),
                      CustomButton(
                        onTap: () async {
                          AppSnackBar.showSnackBar(
                            title: 'Success',
                            message: 'Logged you out successfully',
                            backgroundColor: AppColors.green,
                          );
                          AppSharedPreference.clear();
                          Get.offAllNamed(Routes.login);
                          _bottomNavController.selectedTab.value = 0;
                        },
                        text: 'Log Out',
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
