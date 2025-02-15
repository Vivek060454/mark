import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

class IconWidget extends StatelessWidget {
  final String image;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? imageColor;
  final BoxBorder? borderColor;
  final double? height;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;

  const IconWidget({
    super.key,
    required this.image,
    this.onTap,
    this.backgroundColor,
    this.imageColor,
    this.height,
    this.width,
    this.borderRadius,
    this.borderColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return MyRippleEffectWidget(
      onTap: onTap,
      child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius ?? 0),
            border: borderColor,
          ),
          child: getFileType(image) == 'PNG' || getFileType(image) == 'JPG'
              ? Padding(
                  padding: padding ?? const EdgeInsets.all(0.0),
                  child: Image.asset(
                    image,
                    height: height,
                    width: width,
                    color: imageColor,
                  ),
                )
              : Padding(
                  padding: padding ?? const EdgeInsets.all(0.0),
                  child: SvgPicture.asset(image, height: height, width: width, color: imageColor),
                )),
    );
  }

  String getFileType(String filePath) {
    RegExp regExp = RegExp(r'\.([a-zA-Z0-9]+)(?:[\?\#].*)?$');
    Match? match = regExp.firstMatch(filePath);
    if (match != null && match.groupCount > 0) {
      String extension = match.group(1)!.toLowerCase();
      switch (extension) {
        case 'png':
          return 'PNG';
        case 'jpg':
        case 'jpeg':
          return 'JPG';
        case 'svg':
          return 'SVG';
        default:
          return 'Unknown';
      }
    }

    return 'Unknown';
  }
}
