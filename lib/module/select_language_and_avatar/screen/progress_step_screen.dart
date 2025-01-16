import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';

class ProgressStepScreen extends StatefulWidget {
  const ProgressStepScreen({super.key});

  @override
  State<ProgressStepScreen> createState() => _ProgressStepScreenState();
}

class _ProgressStepScreenState extends State<ProgressStepScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 4.h),
              AppText(
                text: AppString.twoClicksAway,
                fontSize: 24.dp,
                fontWeight: FontWeight.w600,
                fontFamily: AppString.tcccFontFamilyName,
                color: AppColors.redGradient1,
              ),
              SizedBox(height: 10.h),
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
                          color: AppColors.grey,
                        ),
                        CircleAvatar(
                          radius: 4,
                          backgroundColor: AppColors.grey,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: '${AppString.step} 1',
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
                            text: AppString.loginCompletedSuccessfully,
                            fontSize: 16.dp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.successColour,
                            fontFamily: AppString.tcccFontFamilyName,
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      AppText(
                        text: '${AppString.step} 2',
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
                            text: AppString.languageSelection,
                            fontSize: 16.dp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey,
                            fontFamily: AppString.tcccFontFamilyName,
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      AppText(
                        text: '${AppString.step} 3',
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
                            text: AppString.avatarSelection,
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: CustomButtonWithNextIcon(
                  onTap: () {
                    Get.toNamed(Routes.selectLanguageScreen);
                  },
                  text: AppString.selectLanguage,
                  height: 42.dp,
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: AppText(
                  text: AppString.skipForNow,
                  fontSize: 14.dp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.redGradient1,
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
