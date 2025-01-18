import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/loading_widget.dart';

class WelcomeSplashScreen extends StatefulWidget {
  const WelcomeSplashScreen({super.key});

  @override
  State<WelcomeSplashScreen> createState() => _WelcomeSplashScreenState();
}

class _WelcomeSplashScreenState extends State<WelcomeSplashScreen> {
  final ProfileController _profileController = Get.find();

  Image markLogo = Image.asset(
    IconsAsset.mark,
    scale: 4.5,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(markLogo.image, context);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
  }

  apiCall() async {
    await _profileController.getUserProfileApi(
      updateOtherData: true,
      saveProfileImage: true,
      saveOuImage: true,
      navigationOffAllHome: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 25.h),
            Center(child: markLogo),
            SizedBox(height: 4.h),
            AppText(
              text: AppString.welcomeBack,
              fontSize: 22.dp,
              fontWeight: FontWeight.w600,
              fontFamily: AppString.tcccFontFamilyName,
            ),
            const SizedBox(height: 12),
            AppText(
              text: AppString.readyToDiveIn,
              fontSize: 16.dp,
              fontWeight: FontWeight.w400,
              fontFamily: AppString.tcccFontFamilyName,
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            loadingWidget(),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}
