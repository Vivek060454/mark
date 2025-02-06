import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

class ProgressStepScreen extends StatefulWidget {
  const ProgressStepScreen({super.key});

  @override
  State<ProgressStepScreen> createState() => _ProgressStepScreenState();
}

class _ProgressStepScreenState extends State<ProgressStepScreen> {
  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';
  late CrispConfig config;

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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.sizeOf(context).height+135,
            child: Stack(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 13.h),
                      AppText(
                        text: AppString().heyYouAreJustTwoClickAwayFromJoinUs,
                        fontSize: 23.dp,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppString.tcccFontFamilyName,
                        color: AppColors.redGradient1,
                      ),
                      SizedBox(height: 13.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Transform(
                            transform: Matrix4.translationValues(0, 1.h, 0),
                            child: Column(
                              children: [
                                CircleAvatar(
                                  radius: 4,
                                  backgroundColor: AppColors.successColour,
                                ),
                                Container(
                                  height: 14.9.h,
                                  width: 2,
                                  color: AppColors.successColour,
                                ),
                                CircleAvatar(
                                  radius: 4,
                                  backgroundColor: AppColors.successColour,
                                ),
                                Container(
                                  height: 14.9.h,
                                  width: 2,
                                  color:
                                      AppSharedPreference.getLanguagePassed ==
                                              true
                                          ? AppColors.successColour
                                          : AppColors.grey,
                                ),
                                CircleAvatar(
                                  radius: 4,
                                  backgroundColor:
                                      AppSharedPreference.getLanguagePassed ==
                                              true
                                          ? AppColors.successColour
                                          : AppColors.grey,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                text: '${AppString().step} 1',
                                fontSize: 16.dp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.successColour,
                                fontFamily: AppString.tcccFontFamilyName,
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Image.asset(
                                    IconsAsset.success,
                                    scale: 5,
                                  ),
                                  const SizedBox(width: 10),
                                  AppText(
                                    text:
                                        AppString().loginCompletedSuccessfully,
                                    fontSize: 16.dp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.successColour,
                                    fontFamily: AppString.tcccFontFamilyName,
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              AppText(
                                text: '${AppString().step} 2',
                                fontSize: 16.dp,
                                fontWeight: FontWeight.w600,
                                color: AppSharedPreference.getLanguagePassed ==
                                        true
                                    ? AppColors.successColour
                                    : AppColors.grey,
                                fontFamily: AppString.tcccFontFamilyName,
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Image.asset(
                                    AppSharedPreference.getLanguagePassed ==
                                            true
                                        ? IconsAsset.success
                                        : IconsAsset.inProcess,
                                    scale: 5,
                                  ),
                                  const SizedBox(width: 10),
                                  AppText(
                                    text: AppString().languageSelection,
                                    fontSize: 16.dp,
                                    fontWeight: FontWeight.w400,
                                    color:
                                        AppSharedPreference.getLanguagePassed ==
                                                true
                                            ? AppColors.successColour
                                            : AppColors.grey,
                                    fontFamily: AppString.tcccFontFamilyName,
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              AppText(
                                text: '${AppString().step} 3',
                                fontSize: 16.dp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.grey,
                                fontFamily: AppString.tcccFontFamilyName,
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Image.asset(
                                    IconsAsset.inProcess,
                                    scale: 5,
                                  ),
                                  const SizedBox(width: 10),
                                  AppText(
                                    text: AppString().avatarSelection,
                                    fontSize: 16.dp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.grey,
                                    fontFamily: AppString.tcccFontFamilyName,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          MyRippleEffectWidget(
                            onTap: () async {
                              await FlutterCrispChat.openCrispChat(
                                  config: config);
                            },
                            borderRadius: 100,
                            child: Image.asset(
                              IconsAsset.chatIcon,
                              scale: 5,
                            ),
                          ),
                          Expanded(
                            child: CustomButtonWithNextIcon(
                              onTap: () {
                                if (AppSharedPreference.getLanguagePassed ==
                                    true) {
                                  Get.toNamed(Routes.selectAvatarScreen,
                                      arguments: 'onboard');
                                } else {
                                  Get.toNamed(Routes.selectLanguageScreen);
                                }
                              },
                              text:
                                  AppSharedPreference.getLanguagePassed == true
                                      ? AppString().selectAvatar
                                      : AppString().selectLanguage,
                              height: 42.dp,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Row(
                      //   children: [
                      //     const Spacer(),
                      //     MyRippleEffectWidget(
                      //       onTap: () {
                      //         AppSharedPreference.setAllTabPassed(true);
                      //         AppSharedPreference.setLanguagePassed(true);
                      //         AppSharedPreference.setAvatarPassed(true);
                      //         Get.offAllNamed(Routes.welcomeSplashScreen);
                      //       },
                      //       borderRadius: 0,
                      //       child: Padding(
                      //         padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      //         child: Center(
                      //           child: AppText(
                      //             text: AppString().skipForNow,
                      //             fontSize: 14.dp,
                      //             fontWeight: FontWeight.w600,
                      //             color: AppColors.redGradient1,
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //     const Spacer(),
                      //   ],
                      // ),
                      // const SizedBox(height: 10),
                    ],
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * 0.12,
                  child: SvgPicture.asset(LineAsset.step),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
