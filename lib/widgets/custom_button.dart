import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

class CustomButton extends StatelessWidget {
  final Function() onTap;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final String text;
  final double? height;
  final double? width;
  final FontWeight fontWeight;
  final double? fontSize;
  final bool? textBoxColor;

  const CustomButton(
      {super.key,
      required this.onTap,
      this.color,
      this.textColor,
      this.borderColor,
      this.textBoxColor,
      this.height,
      this.width,
      this.fontWeight = FontWeight.w700,
      this.fontSize,
      required this.text});

  @override
  Widget build(BuildContext context) {
    return MyRippleEffectWidget(
      onTap: onTap,
      splashColor: AppColors.black,
      borderRadius: 10,
      child: Container(
        height: height ?? 50.dp,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: color ?? AppColors.textColor.withOpacity(0.8),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor ?? Colors.transparent),
        ),
        alignment: Alignment.center,
        child: AppText(
          text: text,
          color: textColor ?? AppColors.white,
          fontSize: fontSize ?? 17.dp,
          fontWeight: FontWeight.w500,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
