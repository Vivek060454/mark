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
          physics: const BouncingScrollPhysics(), // Smooth scrolling
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 11.h),
                  Stack(
                    children: [
                      Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 20),
                        child: AppText(
                          text: AppString().heyYouAreJustTwoClickAwayFromJoinUs,
                          fontSize: 23.dp,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppString.tcccFontFamilyName,
                          color: AppColors.redGradient1,
                        ),
                      ),
                      SvgPicture.asset(LineAsset.step,width: MediaQuery.of(context).size.width,fit: BoxFit.contain,),
                    ],
                  ),
                  // SizedBox(height: 13.h),

                  /// **Step Indicator and Text**
                 Padding(
                   padding:
                   const EdgeInsets.symmetric(horizontal: 20),
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,

                     children: [
                       Row(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                           Transform(
                             transform: Matrix4.translationValues(0, 1.h, 0),
                             child: Column(
                               children: [
                                 CircleAvatar(
                                     radius: 4,
                                     backgroundColor: AppColors.successColour),
                                 Container(
                                     height: 16.h,
                                     width: 2,
                                     color: AppColors.successColour),
                                 CircleAvatar(
                                     radius: 4,
                                     backgroundColor: AppColors.successColour),
                                 Container(
                                   height: 16.h,
                                   width: 2,
                                   color: AppSharedPreference.getLanguagePassed ==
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
                           Expanded(
                             // Prevents text overflow
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 stepWidget(
                                   step: 1,
                                   text: AppString().loginCompletedSuccessfully,
                                   icon: IconsAsset.success,
                                   color: AppColors.successColour,
                                 ),
                                 SizedBox(height: 8.h),

                                 stepWidget(
                                   step: 2,
                                   text: AppString().languageSelection,
                                   icon: AppSharedPreference.getLanguagePassed ==
                                       true
                                       ? IconsAsset.success
                                       : IconsAsset.inProcess,
                                   color: AppSharedPreference.getLanguagePassed ==
                                       true
                                       ? AppColors.successColour
                                       : AppColors.grey,
                                 ),
                                 SizedBox(height: 8.h),

                                 stepWidget(
                                   step: 3,
                                   text: AppString().avatarSelection,
                                   icon: IconsAsset.inProcess,
                                   color: AppColors.grey,
                                 ),
                                 SizedBox(height: 5.h),

                               ],
                             ),
                           ),
                         ],
                       ),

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
                                 // if (AppSharedPreference.getAllTabPassed ==
                                 //     true) {
                                 //   Get.toNamed(Routes.we,
                                 //       arguments: 'onboard');
                                 // } if (AppSharedPreference.getLanguagePassed ==
                                 //     true) {
                                 //   Get.toNamed(Routes.selectAvatarScreen,
                                 //       arguments: 'onboard');
                                 // } else {
                                   Get.toNamed(Routes.selectLanguageScreen);
                                 // }
                               },
                               text: AppSharedPreference.getLanguagePassed == true
                                   ? AppString().selectAvatar
                                   : AppString().selectLanguage,
                               height: 42.dp,
                             ),
                           ),
                         ],
                       ),
                       const SizedBox(height: 16),
                     ],
                   ),
                 )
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

            ],
          ),
        ),
      ),
    );
  }

  /// **Reusable Widget for Step Items**
  Widget stepWidget(
      {required int step,
      required String text,
      required String icon,
      required Color color}) {
    return SizedBox(
      height: 9.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: '${AppString().step} $step',
            fontSize: 16.dp,
            fontWeight: FontWeight.w600,
            color: color,
            fontFamily: AppString.tcccFontFamilyName,
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(icon, scale: 5),
              const SizedBox(width: 10),
              Expanded(
                // Prevents text from overflowing
                child: AppText(
                  text: text,
                  fontSize: 16.dp,
                  fontWeight: FontWeight.w400,
                  color: color,
                  fontFamily: AppString.tcccFontFamilyName,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
