import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/bottom_navigation_bar/bottom_navigation_screen.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../helper/number_formatter.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/dot_wave.dart';
import '../../../widgets/icon_widget.dart';
import '../controller/card_expansion_controller.dart';
import '../controller/home_controller.dart';

class HomeScoreCardDetail extends StatefulWidget {
  final bool animatedContainer;

  const HomeScoreCardDetail({super.key, this.animatedContainer = false});

  @override
  _HomeScoreCardDetailState createState() => _HomeScoreCardDetailState();
}

class _HomeScoreCardDetailState extends State<HomeScoreCardDetail>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _gradientAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _gradientAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          height: widget.animatedContainer
              ? MediaQuery.of(context).size.height * 0.06
              : MediaQuery.of(context).size.height * 0.09,
          width: widget.animatedContainer
              ? MediaQuery.of(context).size.width * 0.6
              : MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            borderRadius: widget.animatedContainer
                ? BorderRadius.circular(90)
                : BorderRadius.circular(20),
          ),
          child: CustomPaint(
              painter: BorderPainter(_gradientAnimation.value),
              child:
                  DataHomeWidget(animatedContainer: widget.animatedContainer)),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class DataHomeWidget extends StatefulWidget {
  final bool animatedContainer;

  const DataHomeWidget({
    super.key,
    this.animatedContainer = false,
  });

  @override
  State<DataHomeWidget> createState() => _DataHomeWidgetState();
}

class _DataHomeWidgetState extends State<DataHomeWidget> {
  final HomeController homeController = Get.find();
  final CardExpansionController cardExpansionController =
      Get.put(CardExpansionController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cardExpansionController.currentIndex.value = -1;
      cardExpansionController.isExpanded.value = false;
      cardExpansionController.shouldHideOthers.value = false;
      cardExpansionController.expandAndCollapseContainers();
      apiCall();
    });

    super.initState();
  }

  Future<void> apiCall() async {
    await homeController.getScoreCardController(0, '');
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => widget.animatedContainer
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(IconsAsset.dot),
                    AppText(
                      text: ' ${AppString().live}  ',
                      fontSize: 14.dp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.red,
                    ),
                    AppText(
                      text: AppString().execution,
                      fontSize: 13.dp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackTextColor,
                    ),
                  ],
                ),

                // AppText(
                //   text: 'Total Execution',
                //   fontSize: 10.dp,
                //   fontWeight: FontWeight.w400,
                //   color: AppColors.blackTextColor,
                // ),
                homeController.isScoreCardLoading.value
                    ? const WaveDots() // Show loading indicator when loading
                    : const NumberAnimation(),
              ],
            )
          : Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: MyRippleEffectWidget(
                  onTap: () {
                    selectedTab.value = 1;
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    // Center the row horizontally
                    children: [
                      _buildIconWithData(
                          AppString().activeUsers,
                          homeController.scoreCardModel.value.totalUsers ?? 0,
                          IconsAsset.usersTeam,
                          homeController.isScoreCardLoading.value,
                          0),
                      _buildIconWithLiveExecutionData(
                          '',
                          homeController.scoreCardModel.value.noOfExecutions ??
                              0,
                          IconsAsset.totalExecution,
                          homeController.isScoreCardLoading.value,
                          1),
                      _buildIconWithData(
                          AppString().activeTeams,
                          homeController.scoreCardModel.value.noOfTeams ?? 0,
                          IconsAsset.activeTeam,
                          homeController.isScoreCardLoading.value,
                          2),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildIconWithData(
      String title, int data, String icon, bool loading, int index) {
    return Obx(() {
      bool isCurrentExpanded =
          cardExpansionController.currentIndex.value == index &&
              cardExpansionController.isExpanded.value;
      bool isHidden = cardExpansionController.shouldHideOthers.value &&
          cardExpansionController.currentIndex.value != index;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        // Slower animation
        curve: Curves.easeInOutCubic,
        decoration: BoxDecoration(
          borderRadius: widget.animatedContainer
              ? BorderRadius.circular(90)
              : BorderRadius.circular(20),
        ),
        width:
            isCurrentExpanded ? MediaQuery.of(context).size.width * 0.6 : null,
        padding: isCurrentExpanded && index == 0
            ? EdgeInsets.only(
                left: 0) // Space on the left when child 1 is expanded
            : null,
        child: Visibility(
          visible: !isHidden,
          child: CustomPaint(
            painter: isCurrentExpanded ? BorderPainter(2) : null,
            child: Padding(
              padding: EdgeInsets.only(
                  top: 8,
                  left: index == 0 ? 16 : 0,
                  right: index == 2 ? 16 : 0),
              child: Column(
                children: [
                  IconWidget(image: icon),
                  SizedBox(
                    height: 2.dp,
                  ),
                  AppText(
                    text: title,
                    fontSize: isCurrentExpanded ? 13.dp : 10.dp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackTextColor,
                  ),
                  loading
                      ? const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: WaveDots(),
                        )
                      : isCurrentExpanded
                          ? AppText(
                              text: '$data',
                              fontSize: 18.dp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primaryColor1,
                              fontFamily: AppString.tcccFontFamilyName,
                            )
                          : AppText(
                              text: NumberFormatter().formatNumber(data),
                              fontSize: 18.dp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.blackTextColor,
                              fontFamily: AppString.tcccFontFamilyName,
                            ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

// For the icon container with live execution data
  Widget _buildIconWithLiveExecutionData(
      String title, int data, String icon, bool loading, int index) {
    return Obx(() {
      bool isCurrentExpanded =
          cardExpansionController.currentIndex.value == index &&
              cardExpansionController.isExpanded.value;
      bool isHidden = cardExpansionController.shouldHideOthers.value &&
          cardExpansionController.currentIndex.value != index;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 10),
        // Slower animation
        curve: Curves.easeInOutCubic,
        // Slower animation
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        width:
            isCurrentExpanded ? MediaQuery.of(context).size.width * 0.6 : null,
        padding: index == 2 && isCurrentExpanded
            ? EdgeInsets.only(
                right: 0) // No space on the right when child 3 is expanded
            : null,
        child: Visibility(
          visible: !isHidden,
          child: CustomPaint(
            painter: isCurrentExpanded ? BorderPainter(2) : null,
            child: Padding(
              padding: const EdgeInsets.only(top: 1, left: 8, right: 8),
              child: Column(
                children: [
                  Opacity(opacity: 0, child: IconWidget(image: icon)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(IconsAsset.dot),
                      AppText(
                        text: ' ${AppString().live}  ',
                        fontSize: isCurrentExpanded ? 16.dp : 14.dp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.red,
                      ),
                      AppText(
                        text: AppString().executionCaps,
                        fontSize: isCurrentExpanded ? 15.dp : 13.dp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackTextColor,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 4.dp,
                  ),
                  loading
                      ? const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: WaveDots(),
                        )
                      : isCurrentExpanded
                          ? AppText(
                              text: '$data',
                              fontSize: 18.dp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primaryColor1,
                              fontFamily: AppString.tcccFontFamilyName,
                            )
                          : AppText(
                              text: NumberFormatter().formatNumber(data),
                              fontSize: 18.dp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.blackTextColor,
                              fontFamily: AppString.tcccFontFamilyName,
                            ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

class NumberAnimation extends StatefulWidget {
  const NumberAnimation({super.key});

  @override
  _NumberAnimationState createState() => _NumberAnimationState();
}

class _NumberAnimationState extends State<NumberAnimation> {
  final HomeController homeController = Get.find();

  late Timer _timer;
  RxInt _displayedNumber = 0.obs; // The random number to display
  RxInt _finalNumber = 0.obs; // The actual number to show at the end

  @override
  void initState() {
    super.initState();
    _displayedNumber.value = 0;
    _finalNumber.value = 0;
    _finalNumber.value =
        homeController.scoreCardModel.value.noOfExecutions ?? 0;
    _finalNumber.value =
        homeController.scoreCardModel.value.noOfExecutions ?? 0;
    _showRandomNumbers();
  }

  void _showRandomNumbers() {
    const duration = Duration(milliseconds: 600);
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (timer.tick < duration.inMilliseconds / 100) {
        // Generate and show a random number
        // setState(() {
        _displayedNumber.value = Random().nextInt(99999);
        // });
      } else {
        // After the duration, stop showing random numbers and display the final number
        // setState(() {
        _displayedNumber.value = _finalNumber.value;
        // });
        _timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancel the timer when widget is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // AppText(
        //   text: 'Total Execution',
        //   fontSize: 10.dp,
        //   fontWeight: FontWeight.w400,
        //   color: AppColors.blackTextColor,
        // ),
        AnimatedSwitcher(
            duration: const Duration(milliseconds: 100),
            child: Obx(
              () => AppText(
                key: ValueKey<int>(_displayedNumber.value),
                text: '$_displayedNumber',
                fontSize: 14.dp,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor1,
              ),
            )),
      ],
    );
  }
}

class BorderPainter extends CustomPainter {
  final double progress;

  BorderPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..shader = SweepGradient(
        colors: const [
          AppColors.primaryColor1,
          AppColors.lightOrangeColor,
          AppColors.darkOrangeColor,
          AppColors.dashboardColor,
          AppColors.primaryColor1, // Loop back to the start for smoothness
        ],
        stops: const [
          0.0,
          0.25,
          0.5,
          0.75,
          1.0, // Ensure the colors loop seamlessly
        ],
        transform: GradientRotation(progress * 2 * 3.14159), // Smooth rotation
      ).createShader(Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: size.shortestSide / 2,
      ))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2; // Increased border width for better visibility

    final Rect rect = Rect.fromLTWH(
      1, // Adjust for border width
      1,
      size.width - 2,
      size.height - 2,
    );

    final RRect roundedRect = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(25),
    );

    canvas.drawRRect(roundedRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
