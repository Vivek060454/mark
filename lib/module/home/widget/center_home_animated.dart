import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/bottom_navigation_bar/bottom_navigation_screen.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../utils/app_colors.dart';
import '../../../widgets/app_text.dart';
import '../controller/animation_controller.dart';

class ScrollingContainerAnimation extends StatefulWidget {
  const ScrollingContainerAnimation({super.key});

  @override
  _ScrollingContainerAnimationState createState() =>
      _ScrollingContainerAnimationState();
}

class _ScrollingContainerAnimationState
    extends State<ScrollingContainerAnimation> {
  final ScrollingAnimationController scrollingAnimationController = Get.find();

  // var verticalPosition = 0.0.obs;
  // var horizontalPosition = 0.0.obs;
  // var currentIndex = 0.obs;
  // var showItem4 = false.obs;
  // var moveItem3Left = false.obs;
  // var hideItem3 = false.obs;
  // Timer? _timer;

  @override
  void initState() {
    super.initState();
    scrollingAnimationController.startAnimation();
  }
  //
  // void _startAnimation() {
  //   _timer = Timer.periodic(Duration(seconds: 2), (timer) {
  //     // setState(() {
  //       if (currentIndex.value < 2) {
  //         verticalPosition.value -= 100; // Scroll items up
  //       } else if (currentIndex.value == 2) {
  //         moveItem3Left.value = true; // Start moving item 3 to the left
  //         Future.delayed(Duration(milliseconds: 600), () {
  //           // setState(() {
  //             showItem4.value = true; // Show item 4 after item 3 scrolls left
  //           });
  //         // });
  //       }
  //
  //       if (currentIndex.value == 3) {
  //         // Hide item 3 once it moves to the left and transition completes
  //         Future.delayed(Duration(milliseconds: 800), () {
  //           // setState(() {
  //             hideItem3.value = true;
  //             verticalPosition.value = 0;
  //             horizontalPosition.value = 0;
  //             currentIndex.value = 0;
  //             showItem4.value = false;
  //             moveItem3Left.value = false;
  //           });
  //         // });
  //       } else {
  //         currentIndex.value++;
  //       }
  //     // });
  //   });
  // }
  //
  // @override
  // void dispose() {
  //   _timer?.cancel();
  //   super.dispose();
  // }
  @override
  void dispose() {
    scrollingAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> items = [
      Container(
        height: MediaQuery.of(context).size.height * 0.1,
        alignment: Alignment.center,
        child: Container(
          margin: const EdgeInsets.all(8),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.1,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            // Center the content horizontally
            crossAxisAlignment: CrossAxisAlignment.center,
            // Center the content vertically
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 13),
                child: AppText(
                  text: 'Take action now ',
                  fontWeight: FontWeight.w400,
                  fontSize: 26.dp,
                  fontFamily: 'AmbridgeDemoRegular',
                  color: AppColors.white,
                ),
              ),
              const IconWidget(
                image: IconsAsset.exclamation,
                padding: EdgeInsets.only(bottom: 4),
              ),
              MyRippleEffectWidget(
                onTap: () {
                  selectedTab.value = 3;
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 3),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 16),
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(90)),
                  child: Center(
                    child: AppText(
                      text: 'Execution',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.dp,
                      color: AppColors.primaryColor1,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      Container(
        height: MediaQuery.of(context).size.height * 0.1,
        alignment: Alignment.center,
        child: Container(
          margin: const EdgeInsets.all(8),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.1,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            // Center the content horizontally
            crossAxisAlignment: CrossAxisAlignment.center,
            // Center the content vertically
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 13),
                child: AppText(
                  text: 'Be part of the journey ',
                  fontWeight: FontWeight.w400,
                  fontSize: 26.dp,
                  fontFamily: 'AmbridgeDemoRegular',
                  color: AppColors.white,
                ),
              ),
              const IconWidget(
                image: IconsAsset.exclamation,
                padding: EdgeInsets.only(bottom: 4),
              ),
              MyRippleEffectWidget(
                onTap: () {
                  selectedTab.value = 2;
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 19, vertical: 3),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 16),
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(90)),
                  child: Center(
                    child: AppText(
                      text: 'Join now',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.dp,
                      color: AppColors.primaryColor1,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      Container(
        height: MediaQuery.of(context).size.height * 0.1,
        alignment: Alignment.center,
        child: Container(
          margin: const EdgeInsets.all(8),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.1,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            // Center the content horizontally
            crossAxisAlignment: CrossAxisAlignment.center,
            // Center the content vertically
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 13),
                child: AppText(
                  text: 'Get Latest Updates ',
                  fontWeight: FontWeight.w400,
                  fontSize: 22.dp,
                  fontFamily: 'AmbridgeDemoRegular',
                  color: AppColors.white,
                ),
              ),
              const IconWidget(
                image: IconsAsset.exclamation,
                padding: EdgeInsets.only(bottom: 4),
              ),
              MyRippleEffectWidget(
                onTap: () {
                  selectedTab.value = 4;
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 3),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(90)),
                  child: Center(
                    child: AppText(
                      text: 'Connect Now',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.dp,
                      color: AppColors.primaryColor1,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    Obx(()=>
    scrollingAnimationController.showItem4.value
        ? Container(
      height: MediaQuery.of(context).size.height * 0.1,
      alignment: Alignment.center,
      child: Container(
        margin: const EdgeInsets.all(8),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * 0.1,
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          // Center the content horizontally
          crossAxisAlignment: CrossAxisAlignment.center,
          // Center the content vertically
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 9),
              child: AppText(
                text: 'Market Activation Recruitment Week ',
                fontWeight: FontWeight.w400,
                fontSize: 20.dp,
                fontFamily: 'AmbridgeDemoRegular',
                color: AppColors.white,
              ),
            ),
            Image.asset(
              IconsAsset.activation1,
              height: 26.dp,
              width: 26.dp,
            )
            // IconWidget(image: IconsAsset.activation),
          ],
        ),
      ),
    )
        : const SizedBox())
    ];
    return Obx(()=>
        Center(
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.1,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: items.asMap().entries.map((entry) {
                int index = entry.key;
                return AnimatedPositioned(
                  duration: const Duration(milliseconds: 800),
                  // Extended duration for smoothness
                  curve: Curves.easeInOut,
                  // Smooth transition curve
                  top: (index < 3) ? scrollingAnimationController.verticalPosition.value + (index * 100) : null,
                  left: (index == 2 && scrollingAnimationController.moveItem3Left.value)
                      ? -MediaQuery.of(context)
                      .size
                      .width // Move Item 3 out of screen to the left
                      : 0,
                  right: (index == 2 && scrollingAnimationController.moveItem3Left.value)
                      ? MediaQuery.of(context).size.width
                      : 0,
                  // Off-screen after moving
                  child: entry.value,
                );
              }).toList(),
            ),
          ),
        ));
  }
}


