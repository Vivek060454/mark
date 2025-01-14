import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/splash/controller/splash_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashController splashController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // splashController.openScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 14.h),
            Center(
              child: Image.asset(
                IconsAsset.mark,
                scale: 4.5,
              ),
            ),
            SizedBox(height: 1.5.h),
            AppText(
              text: AppString.oneNetwork,
              fontSize: 16.dp,
              fontWeight: FontWeight.w600,
              fontFamily: AppString.tcccFontFamilyName,
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  text: AppString.trueText,
                  fontSize: 16.dp,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppString.tcccFontFamilyName,
                ),
                GradientText(
                  AppString.global,
                  gradient: LinearGradient(
                    colors: AppColors.textGlobalGradient,
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  gradientWidthFactor: 0.8,
                  style: TextStyle(
                    fontSize: 16.dp,
                    fontWeight: FontWeight.w600,
                    fontFamily: AppString.tcccFontFamilyName,
                  ),
                ),
                AppText(
                  text: AppString.impact,
                  fontSize: 16.dp,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppString.tcccFontFamilyName,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
