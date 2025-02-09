import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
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
import '../controller/home_controller.dart';

class HomeScoreCardDetail extends StatefulWidget {
  final bool animatedContainer;

  const HomeScoreCardDetail({super.key, this.animatedContainer = false});

  @override
  _HomeScoreCardDetailState createState() => _HomeScoreCardDetailState();
}

class _HomeScoreCardDetailState extends State<HomeScoreCardDetail> with SingleTickerProviderStateMixin {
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
          margin: widget.animatedContainer? EdgeInsets.only(top: 6,bottom: 6):EdgeInsets.zero,
          height: widget.animatedContainer
              ? 42.dp
              : MediaQuery.of(context).size.height * 0.09,
          width: widget.animatedContainer ? MediaQuery.of(context).size.width * 0.6 : MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            borderRadius: widget.animatedContainer ? BorderRadius.circular(90) : BorderRadius.circular(30),
          ),
          child: CustomPaint(
              painter: BorderPainter(_gradientAnimation.value),
              child: DataHomeWidget(animatedContainer: widget.animatedContainer)),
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
  RxInt expandedIndex = (-1).obs;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
    _startAutoAnimation();
    super.initState();
  }

  apiCall() async {
    await homeController.getScoreCardController(0, '');
  }
  void _startAutoAnimation() async {
    while (mounted) {
      for (int i = 0; i < 3; i++) {
        expandedIndex.value = -2; // First, hide all
        await Future.delayed(Duration(milliseconds: 200)); // Short hiding delay

        expandedIndex.value = i; // Now expand the active child
        await Future.delayed(Duration(milliseconds: 2000)); // Keep expanded

        expandedIndex.value = -2; // Hide all again before showing all
        await Future.delayed(Duration(milliseconds: 200)); // Short hiding delay

        expandedIndex.value = -1; // Show all children
        await Future.delayed(Duration(milliseconds: 800)); // Smooth transition
      }
    }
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
                fontSize: 12.dp,
                fontWeight: FontWeight.w600,
                color: AppColors.red,
              ),
              AppText(
                text: AppString().execution,
                fontSize: 11.dp,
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
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
                    NumberFormatter().formatNumber(homeController.scoreCardModel.value.totalUsers ?? 0),
                    IconsAsset.usersTeam,
                    homeController.isScoreCardLoading.value,0),
                _buildIconWithLiveExecutionData(
                    '',
                    NumberFormatter().formatNumber(homeController.scoreCardModel.value.noOfExecutions ?? 0),
                    IconsAsset.totalExecution,
                    homeController.isScoreCardLoading.value,1),
                _buildIconWithData(
                    AppString().activeTeams,
                    NumberFormatter().formatNumber(homeController.scoreCardModel.value.noOfTeams ?? 0),
                    IconsAsset.activeTeam,
                    homeController.isScoreCardLoading.value,2),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Visibility _buildIconWithData(String title, String data, String icon, bool loading ,int index) {
    bool isExpanded = expandedIndex.value == index;
    bool isCollapsing = expandedIndex.value == -2;
    bool isAllVisible = expandedIndex.value == -1;
    return   Visibility(
      visible: isExpanded || isAllVisible ? true:false ,

      child: AnimatedContainer(
        duration: Duration(milliseconds: 1000),
        curve: Curves.easeInOutCubic,
          // height: widget.animatedContainer
          //     ? MediaQuery.of(context).size.height * 0.06
          //     : MediaQuery.of(context).size.height * 0.09,
          width:isExpanded ?MediaQuery.of(context).size.width * 0.6:MediaQuery.of(context).size.width * 0.2 ,
          decoration: BoxDecoration(
          borderRadius: widget.animatedContainer ? BorderRadius.circular(90) : BorderRadius.circular(30),),

        child:CustomPaint(
          painter:isAllVisible?null:BorderPainter(2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              IconWidget(image: icon),
              SizedBox(
                height: 2.dp,
              ),
              AppText(
                text: title,
                fontSize: 10.dp,
                fontWeight: FontWeight.w600,
                color: AppColors.blackTextColor,
              ),
              loading
                  ? const Padding(
                padding: EdgeInsets.only(top: 2),
                child: WaveDots(),
              )
                  : AppText(
                text: data,
                fontSize: 18.dp,
                fontWeight: FontWeight.w400,
                color: AppColors.blackTextColor,
                fontFamily: AppString.tcccFontFamilyName,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconWithLiveExecutionData(String title, String data, String icon, bool loading,int index) {
    bool isExpanded = expandedIndex.value == index;
    bool isCollapsing = expandedIndex.value == -2;
    bool isAllVisible = expandedIndex.value == -1;
    return  Visibility(
      visible: isExpanded || isAllVisible ? true:false ,
      // Smooth fade-in and fade-out
      child: AnimatedContainer(
          duration: Duration(milliseconds: 1000),// Slower and smoother expansion
          curve: Curves.easeInOutCubic,
          // height: widget.animatedContainer
        //     ? MediaQuery.of(context).size.height * 0.06
        //     : MediaQuery.of(context).size.height * 0.09,
          width:isExpanded ?MediaQuery.of(context).size.width * 0.6:MediaQuery.of(context).size.width * 0.4 ,

          decoration: BoxDecoration(
            borderRadius: widget.animatedContainer ? BorderRadius.circular(90) : BorderRadius.circular(30),
          ),
          child: CustomPaint(
            painter: BorderPainter(2),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),

              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Opacity(opacity: 0, child: IconWidget(image: icon)),
                  // SizedBox(
                  //   height: 2.dp,
                  // ),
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
                        text: AppString().executionCaps,
                        fontSize: 13.dp,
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
                      : AppText(
                    text: data,
                    fontSize: 18.dp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.blackTextColor,
                    fontFamily: AppString.tcccFontFamilyName,
                  ),
                ],
              ),
            ),
          )),
    );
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
  int _displayedNumber = 0; // The random number to display
  int _finalNumber = 0; // The actual number to show at the end

  @override
  void initState() {
    super.initState();
    _finalNumber = homeController.scoreCardModel.value.noOfExecutions ?? 0;
    _showRandomNumbers();
  }

  void _showRandomNumbers() {
    const duration = Duration(milliseconds: 600);
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (timer.tick < duration.inMilliseconds / 100) {
        // Generate and show a random number
        setState(() {
          _displayedNumber = Random().nextInt(99999);
        });
      } else {
        // After the duration, stop showing random numbers and display the final number
        setState(() {
          _displayedNumber = _finalNumber;
        });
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
          child: AppText(
            key: ValueKey<int>(_displayedNumber),
            text: '$_displayedNumber',
            fontSize: 14.dp,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor1,
          ),
        ),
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
      ..strokeWidth = 3; // Increased border width for better visibility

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
