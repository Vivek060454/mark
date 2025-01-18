import 'package:flutter/material.dart';
import 'dart:math';

import '../utils/app_colors.dart';



class WaveDots extends StatefulWidget {
final Color? color;
  const WaveDots({super.key,this.color});

  @override
  _WaveDotsState createState() => _WaveDotsState();
}

class _WaveDotsState extends State<WaveDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            DotWidget(
              offset: sin(_controller.value * 2 * pi),
              positiveColor:widget.color?? AppColors.primaryColor1,
              negativeColor:widget.color?? AppColors.primaryColor1.withOpacity(0.4),
            ),
            const SizedBox(width: 8),
            DotWidget(
              offset: sin((_controller.value * 2 * pi) + pi / 2),
              positiveColor:widget.color?? AppColors.primaryColor1,
              negativeColor:widget.color?? AppColors.primaryColor1.withOpacity(0.4),
            ),
            const SizedBox(width: 8),
            DotWidget(
              offset: sin((_controller.value * 2 * pi) + pi),
              positiveColor: widget.color?? AppColors.primaryColor1,
              negativeColor: widget.color?? AppColors.primaryColor1.withOpacity(0.4),
            ),
          ],
        );
      },
    );
  }
}

class DotWidget extends StatelessWidget {
  final double offset;
  final Color positiveColor;
  final Color negativeColor;

  const DotWidget({super.key, 
    required this.offset,
    required this.positiveColor,
    required this.negativeColor,
  });

  @override
  Widget build(BuildContext context) {
    // Determine the color based on the position of the dot
    Color currentColor = offset >= 0 ? positiveColor : negativeColor;

    return Transform.translate(
      offset: Offset(0, -offset * 2), // Adjust amplitude (height) of wave here
      child: CircleAvatar(
        radius: 4.0,
        backgroundColor: currentColor, // Use the dynamically determined color
      ),
    );
  }
}
