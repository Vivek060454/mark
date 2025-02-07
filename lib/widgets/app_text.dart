import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';

class AppText extends StatelessWidget {
  final String text;
  final String? fontFamily;
  final Color? color;
  final FontWeight? fontWeight;
  final double? fontSize;
  final TextAlign? textAlign;
  final double? height;
  final int? maxLines;
  final TextOverflow? overflow;
  final double? letterSpacing;
  final double? wordSpacing;
  final bool? softWrap;
  final TextDecoration? decoration;
  final List<Shadow>? shadow;
  final FontStyle? fontStyle;

  const AppText(
      {super.key,
      required this.text,
      this.color,
      this.fontWeight,
      this.fontSize,
      this.textAlign,
      this.softWrap,
      this.height,
      this.maxLines,
      this.overflow,
      this.letterSpacing,
      this.wordSpacing,
      this.fontFamily,
      this.decoration,
      this.shadow,
      this.fontStyle});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      softWrap: softWrap,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
          shadows: shadow,
          fontFamily: fontFamily ?? AppString.fontFamilyName,
          color: color ?? AppColors.black,
          fontWeight: fontWeight ?? FontWeight.w400,
          fontSize: fontSize ?? 14.dp,
          height: height,
          letterSpacing: letterSpacing,
          wordSpacing: wordSpacing,
          decoration: decoration,
          fontStyle: fontStyle),
    );
  }
}

class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;
  final double gradientWidthFactor;

  const GradientText(
    this.text, {
    super.key,
    required this.gradient,
    required this.style,
    this.gradientWidthFactor = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) {
        final reducedWidth = bounds.width * gradientWidthFactor;
        return gradient.createShader(
          Rect.fromLTWH(
            0,
            0,
            reducedWidth,
            bounds.height,
          ),
        );
      },
      child: Text(
        text,
        style: style.copyWith(color: Colors.white),
      ),
    );
  }
}
