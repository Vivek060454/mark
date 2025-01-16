import 'package:flutter/cupertino.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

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
    )..repeat(); // Repeat the animation indefinitely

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
          homeController.isScoreCardLoading.value?WaveDots():     AppText(
            text:  '${homeController.scoreCardModel.value.totalUsers??' '}',
            fontSize: 14.dp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackTextColor,
          ),

        ],
      ),

    ):
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              // Center the row horizontally
              children: [
                _buildIconWithData('Active Users',formatNumber(homeController.scoreCardModel.value.totalUsers??0) , IconsAsset.usersTeam,homeController.isScoreCardLoading.value),
                _buildIconWithData(
                    'Total Execution',formatNumber(homeController.scoreCardModel.value.noOfExecutions??0)  , IconsAsset.totalExecution,homeController.isScoreCardLoading.value),
                _buildIconWithData('Active Teams', formatNumber(homeController.scoreCardModel.value.noOfTeams??0) , IconsAsset.activeTeam,homeController.isScoreCardLoading.value),
              ],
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
  String formatNumber(int number) {
    if (number < 1000) {
      return number.toString();
    } else if (number >= 1000 && number < 100000) {
      return (number / 1000).toStringAsFixed(1) + 'K';
    } else if (number >= 100000 && number < 10000000) {
      return (number / 100000).toStringAsFixed(1) + 'L';
    } else if (number >= 10000000 && number < 1000000000) {
      return (number / 1000000).toStringAsFixed(1) + 'M';
    } else if (number >= 1000000000) {
      return (number / 1000000000).toStringAsFixed(1) + 'B';
    }
    return number.toString(); // Default return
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
          AppColors.primaryColor,
          AppColors.lightOrangeColor,
          AppColors.darkOrangeColor,
          AppColors.dashboardColor,
          AppColors.primaryColor, // Loop back to the start for smoothness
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
      ..strokeWidth = 6; // Increased border width for better visibility

    final Rect rect = Rect.fromLTWH(
      2, // Adjust for border width
      2,
      size.width - 4,
      size.height - 4,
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
