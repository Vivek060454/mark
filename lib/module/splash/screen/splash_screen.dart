import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mark_app/module/splash/controller/splash_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/line_animation/line_animation.dart';
import 'package:upgrader/upgrader.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  bool showLottie = true;
  late AnimationController _controller;
  double screenHeight = 0;
  double screenWidth = 0;
  final SplashController splashController = Get.find();
  late List<Offset> points;
  bool loading = false;
  @override
  void initState() {
    super.initState();
    checkDevice();
  }

  Future<void> checkDevice() async {
    loading = true;
    if (Platform.isIOS) {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      String deviceModel = iosInfo.utsname.machine.toLowerCase();

      // List of iPhones 11 and below
      List<String> oldiPhones = [
        "iphone13,1",
        "iphone13,2",
        "iphone13,3",
        "iphone13,4",
        "iphone12,1",
        "iphone11,8", // iPhone XR
        "iphone11,2", // iPhone XS
        "iphone11,6", // iPhone XS Max
        "iphone10,1", "iphone10,4", // iPhone 8
        "iphone10,2", "iphone10,5", // iPhone 8 Plus
        "iphone10,3", "iphone10,6", // iPhone X
        "iphone9,1", "iphone9,3", // iPhone 7
        "iphone9,2", "iphone9,4", // iPhone 7 Plus
        // Add other older models if needed
      ];
      print("device ${deviceModel}");
      if (oldiPhones.contains(deviceModel)) {
        setState(() {
          showLottie = false;
        });
        Future.delayed(Duration(seconds: 3), () {
          splashController.openScreen();
        });
        loading = false;
        setState(() {

        });
      } else {
        initializeLottie();
      }
    } else {
      initializeLottie();
    }
    loading = false;
    setState(() {

    });
  }
  void initializeLottie() {
    _controller = AnimationController(
      // duration: const Duration(seconds: 3),
      vsync: this,
    );
    // _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.addListener(() {
      print("Posotion. ${_controller.isCompleted}");
      if (_controller.isCompleted) {
        splashController.openScreen();
      }
    });
    setState(() {

    });
  }

  void _updatePoints() {
    points = [
      Offset(-screenWidth * 0.09, screenHeight * 0.1),
      Offset(screenWidth * 0.12, screenHeight * 0.18),
      Offset(screenWidth * 0.38, -screenHeight * 0.02),
      Offset(screenWidth * 0.77, screenHeight * 0.03),
      Offset(screenWidth, -screenHeight * 0.07),
    ];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(markLogo.image, context);
    screenHeight = MediaQuery.of(context).size.height;
    screenWidth = MediaQuery.of(context).size.width;
    _updatePoints();
  }

  @override
  void dispose() {
    // _controller.dispose();
    super.dispose();
  }

  Image markLogo = Image.asset(
    IconsAsset.splash,
    scale: 3,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: UpgradeAlert(
        upgrader: Upgrader(durationUntilAlertAgain: Duration(seconds: 2)),
        dialogStyle: Platform.isIOS ? UpgradeDialogStyle.cupertino : UpgradeDialogStyle.material,
        barrierDismissible: false,
        showIgnore: false,
        showLater: false,
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                const Spacer(),
                  Center(
                    child: AppText(
                      text: AppString().welcomeTo,
                      fontSize: 18.dp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppString.tcccFontFamilyName,
                    ),
                  ),
                  const SizedBox(height: 4),
                  showLottie
                      ?
                      loading == false?
                  SizedBox(
                    height: screenHeight*0.4,
                    child: Stack(
                      children: [
                        const IconWidget(image: IconsAsset.splashIcon,),
                        Lottie.asset(
                          // frameRate: FrameRate(25),
                          'assets/lottie/welcome_lottie_v2.json',
                          animate: true,
                          repeat: false,
                          controller: _controller,

                          onLoaded: (composition) {
                            // Play Lottie animation 2x faster
                            //  composition.duration * 0.3;
                            _controller
                              ..duration = composition.duration*0.4
                              ..forward();
                            print("Posotion ${composition.duration}. and ${_controller.isCompleted}");
                          },
                        ),
                      ],
                    ),
                  ):const IconWidget(image: IconsAsset.splashIcon):
                  const IconWidget(image: IconsAsset.splashIcon),
                  const SizedBox(height: 40),
                  const Spacer(),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     AppText(
                  //       text: AppString.trueText,
                  //       fontSize: 16.dp,
                  //       fontWeight: FontWeight.w600,
                  //       fontFamily: AppString.tcccFontFamilyName,
                  //     ),
                  //     GradientText(
                  //       AppString.global,
                  //       gradient: LinearGradient(
                  //         colors: AppColors.textGlobalGradient,
                  //         begin: Alignment.centerLeft,
                  //         end: Alignment.centerRight,
                  //       ),
                  //       gradientWidthFactor: 0.8,
                  //       style: TextStyle(
                  //         fontSize: 16.dp,
                  //         fontWeight: FontWeight.w600,
                  //         fontFamily: AppString.tcccFontFamilyName,
                  //       ),
                  //     ),
                  //     AppText(
                  //       text: AppString.impact,
                  //       fontSize: 16.dp,
                  //       fontWeight: FontWeight.w600,
                  //       fontFamily: AppString.tcccFontFamilyName,
                  //     ),
                  //   ],
                  // ),
                  /// animation
                  // Expanded(
                  //   child: LineAnimation(
                  //     points: points,
                  //     animation: _animation,
                  //     color1: AppColors.redGradient1,
                  //     color2: AppColors.orangeGradient2,
                  //     color3: AppColors.lightBlueGradient4,
                  //   ),
                  // ),
                ],
              ),
              Positioned(
                top: MediaQuery.of(context).size.height * 0.05,
                child: SvgPicture.asset(LineAsset.splash),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class SplashScreenV2 extends StatefulWidget {
  const SplashScreenV2({super.key});

  @override
  State<SplashScreenV2> createState() => _SplashScreenV2State();
}

class _SplashScreenV2State extends State<SplashScreenV2> with SingleTickerProviderStateMixin {
  final SplashController splashController = Get.find();

  double screenHeight = 0;
  double screenWidth = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: UpgradeAlert(
        upgrader: Upgrader(durationUntilAlertAgain: Duration(seconds: 2)),
        dialogStyle: Platform.isIOS ? UpgradeDialogStyle.cupertino : UpgradeDialogStyle.material,
        barrierDismissible: false,
        showIgnore: false,
        showLater: false,
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  Center(
                    child: AppText(
                      text: AppString().welcomeTo,
                      fontSize: 18.dp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppString.tcccFontFamilyName,
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: screenHeight*0.4,
                    child: IconWidget(image: IconsAsset.splashIcon)
                  ),
                  const SizedBox(height: 40),
                  const Spacer(),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     AppText(
                  //       text: AppString.trueText,
                  //       fontSize: 16.dp,
                  //       fontWeight: FontWeight.w600,
                  //       fontFamily: AppString.tcccFontFamilyName,
                  //     ),
                  //     GradientText(
                  //       AppString.global,
                  //       gradient: LinearGradient(
                  //         colors: AppColors.textGlobalGradient,
                  //         begin: Alignment.centerLeft,
                  //         end: Alignment.centerRight,
                  //       ),
                  //       gradientWidthFactor: 0.8,
                  //       style: TextStyle(
                  //         fontSize: 16.dp,
                  //         fontWeight: FontWeight.w600,
                  //         fontFamily: AppString.tcccFontFamilyName,
                  //       ),
                  //     ),
                  //     AppText(
                  //       text: AppString.impact,
                  //       fontSize: 16.dp,
                  //       fontWeight: FontWeight.w600,
                  //       fontFamily: AppString.tcccFontFamilyName,
                  //     ),
                  //   ],
                  // ),
                  /// animation
                  // Expanded(
                  //   child: LineAnimation(
                  //     points: points,
                  //     animation: _animation,
                  //     color1: AppColors.redGradient1,
                  //     color2: AppColors.orangeGradient2,
                  //     color3: AppColors.lightBlueGradient4,
                  //   ),
                  // ),
                ],
              ),
              Positioned(
                top: MediaQuery.of(context).size.height * 0.05,
                child: SvgPicture.asset(LineAsset.splash),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
