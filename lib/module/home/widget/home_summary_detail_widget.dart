import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mark_app/module/bottom_navigation_bar/bottom_navigation_screen.dart';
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
  const HomeScoreCardDetail({super.key,  this.animatedContainer=false});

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
      duration: Duration(seconds: 2),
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
          height:widget.animatedContainer?MediaQuery.of(context).size.height * 0.06: MediaQuery.of(context).size.height * 0.09,
          width: widget.animatedContainer?MediaQuery.of(context).size.width * 0.6:MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            borderRadius: widget.animatedContainer?BorderRadius.circular(90):BorderRadius.circular(20),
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
    super.key,  this.animatedContainer=false,
  });

  @override
  State<DataHomeWidget> createState() => _DataHomeWidgetState();
}

class _DataHomeWidgetState extends State<DataHomeWidget> {
  final homeController = Get.put(HomeController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());

    super.initState();
  }
  apiCall() async {
    await homeController.getScoreCardController();
  }
  @override
  Widget build(BuildContext context) {
    return Obx(()=>
    widget.animatedContainer?Container(

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          AppText(
            text:  'Total Execution',
            fontSize: 10.dp,
            fontWeight: FontWeight.w400,
            color: AppColors.blackTextColor,
          ),
          homeController.isScoreCardLoading.value
              ? WaveDots() // Show loading indicator when loading
              : NumberAnimation(),
        ],
      ),

    ):
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: MyRippleEffectWidget(
              onTap: (){
                selectedTab.value=1;
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // Center the row horizontally
                children: [
                  _buildIconWithData('Active Users',NumberFormatter().formatNumber(homeController.scoreCardModel.value.totalUsers??0) , IconsAsset.usersTeam,homeController.isScoreCardLoading.value),
                  _buildIconWithData(
                      'Total Execution', NumberFormatter().formatNumber(homeController.scoreCardModel.value.noOfExecutions??0) , IconsAsset.totalExecution,homeController.isScoreCardLoading.value),
                  _buildIconWithData('Active Teams', NumberFormatter().formatNumber(homeController.scoreCardModel.value.noOfTeams??0) , IconsAsset.activeTeam,homeController.isScoreCardLoading.value),
                ],
              ),
            ),
          ),
        )
    );
  }

  Padding _buildIconWithData(String title, String data, String icon,bool loading) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        children: [
          IconWidget(image: icon),
          SizedBox(
            height: 2.dp,
          ),
          AppText(
            text: title,
            fontSize: 10.dp,
            fontWeight: FontWeight.w400,
            color: AppColors.blackTextColor,
          ),
          loading?Padding(
            padding: const EdgeInsets.only(top: 2),
            child: WaveDots(),
          ):
          AppText(
            text: data,
            fontSize: 18.dp,
            fontWeight: FontWeight.w400,
            color: AppColors.blackTextColor,
          ),
        ],
      ),
    );
  }
}
class NumberAnimation extends StatefulWidget {
  const NumberAnimation({super.key});

  @override
  _NumberAnimationState createState() => _NumberAnimationState();
}

class _NumberAnimationState extends State<NumberAnimation> {
  final homeController = Get.put(HomeController());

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
    _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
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
    return Container(
      child: Column(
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
            duration: Duration(milliseconds: 100),
            child: AppText(
              key: ValueKey<int>(_displayedNumber),
              text: '$_displayedNumber',
              fontSize: 14.dp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor1,
            ),
          ),
        ],
      ),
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
        colors: [
          AppColors.primaryColor1,
          AppColors.lightOrangeColor,
          AppColors.darkOrangeColor,
          AppColors.dashboardColor,
          AppColors.primaryColor1, // Loop back to the start for smoothness
        ],
        stops: [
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
      ..strokeWidth = 4; // Increased border width for better visibility

    final Rect rect = Rect.fromLTWH(
      1, // Adjust for border width
      1,
      size.width - 2,
      size.height - 2,
    );

    final RRect roundedRect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(20),
    );

    canvas.drawRRect(roundedRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
