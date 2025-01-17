import 'dart:ui';

import 'package:flutter/material.dart';

class LineAnimation extends StatelessWidget {
  final List<Offset> points;
  final Animation<double> animation;
  final Color color1;
  final Color color2;
  final Color color3;

  const LineAnimation({
    super.key,
    required this.points,
    required this.animation,
    required this.color1,
    required this.color2,
    required this.color3,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomPaint(
        size: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height * 0.5),
        painter: GradientLinePainter(
          points: points,
          animation: animation,
          color1: color1,
          color2: color2,
          color3: color3,
        ),
      ),
    );
  }
}

class GradientLinePainter extends CustomPainter {
  final List<Offset> points;
  final Animation<double> animation;
  final Color color1;
  final Color color2;
  final Color color3;

  GradientLinePainter({
    required this.points,
    required this.animation,
    required this.color1,
    required this.color2,
    required this.color3,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final gradient = LinearGradient(
      colors: [color1, color2, color3],
      stops: [0.0, animation.value * 0.5, animation.value],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    Paint paint = Paint()
      ..shader = gradient
      ..strokeWidth = 9.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    Path path = Path();

    Path fullPath = _createSmoothPath(points);

    PathMetrics pathMetrics = fullPath.computeMetrics();
    for (final metric in pathMetrics) {
      final animatedPath = metric.extractPath(0, metric.length * animation.value);
      path.addPath(animatedPath, Offset.zero);
    }

    canvas.drawPath(path, paint);
  }

  Path _createSmoothPath(List<Offset> points) {
    Path path = Path();
    if (points.isNotEmpty) {
      path.moveTo(points[0].dx, points[0].dy);

      for (int i = 1; i < points.length; i++) {
        final currentPoint = points[i];
        final previousPoint = points[i - 1];
        final controlPoint = Offset(
          (previousPoint.dx + currentPoint.dx) / 2,
          (previousPoint.dy + currentPoint.dy) / 2,
        );
        path.quadraticBezierTo(
          previousPoint.dx,
          previousPoint.dy,
          controlPoint.dx,
          controlPoint.dy,
        );
      }
      path.lineTo(points.last.dx, points.last.dy);
    }
    return path;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
