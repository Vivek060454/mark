import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/bottom_navigation_bar/bottom_navigation_screen.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/home/controller/type_animation_controller.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/module/select_language_and_avatar/controller/select_language_and_avatar_controller.dart';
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

class _WelcomeSplashScreenState extends State<WelcomeSplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation1;
  late Animation<Color?> _colorAnimation2;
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
    selectedTab.value = 0;
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
    _controller = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    )..repeat(reverse: true);

    _colorAnimation1 = ColorTween(
      begin: AppColors.redGradient1,
      end: AppColors.lightOrangeGradient3,
    ).animate(_controller);

    _colorAnimation2 = ColorTween(
      begin: AppColors.orangeGradient2,
      end: AppColors.lightBlueGradient4,
    ).animate(_controller);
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
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(height: 25.h),
                Center(child: markLogo),
                SizedBox(height: 4.h),
                AppText(
                  text: AppString().awesome,
                  fontSize: 20.dp,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppString.aBeeZeeFont,
                ),
                const SizedBox(height: 30),
                AppText(
                  text: AppString().youAreAllSetFor,
                  fontSize: 16.dp,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppString.aBeeZeeFont,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return ShaderMask(
                      shaderCallback: (bounds) {
                        return LinearGradient(
                          colors: [
                            _colorAnimation1.value ?? AppColors.redGradient1.withOpacity(0.7),
                            _colorAnimation2.value ?? AppColors.orangeGradient2,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(bounds);
                      },
                      child: AppText(
                       text: AppString().trueGlobalImpact,
                        fontSize: 17.dp,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppString.tcccFontFamilyName,
                        color: AppColors.white,
                      ),
                    );
                  },
                ),
                const Spacer(),
                loadingWidget(),
                SizedBox(height: 10.h),
              ],
            ),
            SvgPicture.asset(LineAsset.welcome,width: MediaQuery.of(context).size.width,fit: BoxFit.contain,),

          ],
        ),
      ),
    );
  }
}
