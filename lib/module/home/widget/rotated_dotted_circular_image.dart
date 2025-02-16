import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mark_app/utils/app_colors.dart';

import '../../../helper/shared_preference.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../Notification/controller/notification_controller.dart';

class ProfilePictureWidget extends StatefulWidget {
  const ProfilePictureWidget({
    super.key
  });

  @override
  State<ProfilePictureWidget> createState() => _ProfilePictureWidgetState();
}

class _ProfilePictureWidgetState extends State<ProfilePictureWidget>
    with SingleTickerProviderStateMixin {
  final NotificationController notificationController = Get.find();

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.only(right: 11,),
      child: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: LineBorderPainter(
                rotationAngle: _controller.value * 2 * 3.14159,
              ),
              child: child,
            );
          },
          child: Badge.count(
            largeSize: 20,
            offset: Offset(6, 2),
            count: notificationController.totalNotification.value,
            child: SizedBox(

              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Center(
                  child: ClipOval(
                    child: roundNetworkCacheImgWidget(
                      imageUrl: AppSharedPreference.getOnlineProfileImage ?? '',
                      width: size.height*0.04,
                      height: size.height*0.04,
                      errorWidget: (p0, p1, p2) => Image.file(
                        File(AppSharedPreference.getOfflineProfileImage ?? ''),
                        width: size.height*0.04, // Slightly larger to accommodate the rotating border
                        height: size.height*0.04,
                        fit: BoxFit.cover,),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LineBorderPainter extends CustomPainter {
  final double rotationAngle;

  LineBorderPainter({required this.rotationAngle});

  @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      AppColors.redGradient1,
      AppColors.orangeGradient2,
      AppColors.lightBlueGradient4
    ];
    const double lineLength = 4;
    const double spacing = 3;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - lineLength / 2;

    final totalCircumference = 2 * 3.14159 * radius;
    final numLines = (totalCircumference / (lineLength + spacing)).floor();

    for (int i = 0; i < numLines; i++) {
      final startTheta = (i / numLines) * 2 * 3.14159 + rotationAngle;
      final endTheta = startTheta + (lineLength / radius);

      final startX = center.dx + radius * cos(startTheta);
      final startY = center.dy + radius * sin(startTheta);
      final endX = center.dx + radius * cos(endTheta);
      final endY = center.dy + radius * sin(endTheta);
      final gradient = LinearGradient(
        colors: [
          AppColors.redGradient1,
          AppColors.orangeGradient2,
          AppColors.lightBlueGradient4
        ],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

      canvas.drawLine(
        Offset(startX, startY),
        Offset(endX, endY),
        Paint()
          ..shader = gradient
          // ..color = colors[i % colors.length]
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant LineBorderPainter oldDelegate) {
    return oldDelegate.rotationAngle != rotationAngle;
  }
}


