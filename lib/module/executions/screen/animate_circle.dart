import 'dart:math';

import 'package:flutter/cupertino.dart';

import '../../../utils/app_colors.dart';

class LineBorderPainterV2 extends CustomPainter {
  final double rotationAngle;

  LineBorderPainterV2({required this.rotationAngle});

  @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      AppColors.redGradient1,
      AppColors.orangeGradient2,
      AppColors.lightBlueGradient4
    ];
    const double lineLength = 4; // Smaller lines for profile picture
    const double spacing = 1; // Smaller spacing for profile picture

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
  bool shouldRepaint(covariant LineBorderPainterV2 oldDelegate) {
    return oldDelegate.rotationAngle != rotationAngle;
  }
}
