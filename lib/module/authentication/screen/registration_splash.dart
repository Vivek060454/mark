import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/loading_widget.dart';

class RegistrationSplash extends StatefulWidget {
  const RegistrationSplash({super.key});

  @override
  State<RegistrationSplash> createState() => _RegistrationSplashState();
}

class _RegistrationSplashState extends State<RegistrationSplash>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation1;
  late Animation<Color?> _colorAnimation2;

  Image markLogo = Image.asset(
    IconsAsset.congratulations,
    scale: 1.0,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(markLogo.image, context);
  }

  @override
  @override
  void initState() {
    super.initState();
    // selectedTab.value = 0;
    WidgetsBinding.instance.addPostFrameCallback((_) => navi());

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

    // });
  }

  navi() {
    Future.delayed(const Duration(seconds: 2), () {

        Get.offAllNamed(Routes.login);
    });
  }

  @override
  void dispose() {
    _controller.stop();
    _controller.dispose();

    super.dispose();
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
                SizedBox(height: 2.h),
                AppText(
                  text: AppString().youSuccessfullyRegisteredForMARK,
                  fontSize: 16.dp,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                  fontFamily: AppString.aBeeZeeFont,
                ),
                const SizedBox(height: 90),
                AppText(
                  text: AppString().updateCredential,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  fontSize: 16.dp,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppString.aBeeZeeFont,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 26),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return ShaderMask(
                      shaderCallback: (bounds) {
                        return LinearGradient(
                          colors: [
                            _colorAnimation1.value ??
                                AppColors.redGradient1.withOpacity(0.7),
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
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
            SvgPicture.asset(
              LineAsset.welcome,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
