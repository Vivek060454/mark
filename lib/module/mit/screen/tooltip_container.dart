import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TooltipContainer extends StatelessWidget {
  final String svgPath;
  final Widget child;

  const TooltipContainer({
    super.key,
    required this.svgPath,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Background SVG Asset
        Positioned.fill(
          child: SvgPicture.asset(
            svgPath,
            fit: BoxFit.cover, // Make it responsive and cover the screen
          ),
        ),
        // Content over the background
        Padding(
          padding:  EdgeInsets.all(16.dp),
          child: Center(
            child: child,
          ),
        ),
      ],
    );
  }
}
