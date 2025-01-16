import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

class SelectLanguageScreen extends StatefulWidget {
  const SelectLanguageScreen({super.key});

  @override
  State<SelectLanguageScreen> createState() => _SelectLanguageScreenState();
}

class _SelectLanguageScreenState extends State<SelectLanguageScreen> {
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
              Center(
                child: Image.asset(
                  IconsAsset.selectLanguage,
                  scale: 4,
                ),
              ),
              SizedBox(height: 4.h),
              AppText(
                text: AppString.languageSelection,
                fontSize: 17.dp,
                fontWeight: FontWeight.w400,
                fontFamily: AppString.tcccFontFamilyName,
                color: AppColors.blackTabHeading,
              ),
              const Spacer(),
              Row(
                children: [
                  MyRippleEffectWidget(
                    onTap: () {},
                    borderRadius: 100,
                    child: Image.asset(
                      IconsAsset.chatIcon,
                      scale: 5,
                    ),
                  ),
                  Expanded(
                    child: CustomButtonWithNextIcon(
                      onTap: () {
                        Get.toNamed(Routes.selectAvatarScreen);
                      },
                      text: AppString.next,
                      height: 42.dp,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }
}
