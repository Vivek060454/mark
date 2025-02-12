import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

class CustomButton extends StatelessWidget {
  final Function() onTap;
  final Color? color;
  final Color? splashColor;
  final Color? textColor;
  final Color? borderColor;
  final String text;
  final double? myRippleEffectWidgetRadius;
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
      this.myRippleEffectWidgetRadius,
      this.borderColor,
      this.textBoxColor,
      this.splashColor,
      this.height,
      this.width,
      this.fontWeight = FontWeight.w700,
      this.fontSize,
      required this.text});

  @override
  Widget build(BuildContext context) {
    return MyRippleEffectWidget(
      onTap: onTap,
      splashColor: splashColor ?? AppColors.grey,
      borderRadius: myRippleEffectWidgetRadius ?? 6,
      child: Container(
        height: height ?? 50.dp,
        width: width ?? double.maxFinite,
        decoration: BoxDecoration(
          color: color ?? AppColors.redGradient1,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: borderColor ?? Colors.transparent),
        ),
        alignment: Alignment.center,
        child: AppText(
          text: text,
          color: textColor ?? AppColors.white,
          fontSize: fontSize ?? 15.dp,
          fontWeight: FontWeight.w600,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

class CustomButtonWithNextIcon extends StatelessWidget {
  final Function() onTap;
  final Color? color;
  final Color? splashColor;
  final Color? textColor;
  final Color? borderColor;
  final Color? iconColor;
  final String text;
  final double? myRippleEffectWidgetRadius;
  final double? height;
  final double? width;
  final FontWeight fontWeight;
  final double? fontSize;
  final bool? textBoxColor;

  const CustomButtonWithNextIcon(
      {super.key,
      required this.onTap,
      this.color,
      this.iconColor,
      this.textColor,
      this.myRippleEffectWidgetRadius,
      this.borderColor,
      this.textBoxColor,
      this.splashColor,
      this.height,
      this.width,
      this.fontWeight = FontWeight.w700,
      this.fontSize,
      required this.text});

  @override
  Widget build(BuildContext context) {
    return MyRippleEffectWidget(
      onTap: onTap,
      splashColor: splashColor ?? AppColors.grey,
      borderRadius: myRippleEffectWidgetRadius ?? 6,
      child: Container(
        height: height ?? 50.dp,
        width: width ?? double.maxFinite,
        decoration: BoxDecoration(
          color: color ?? AppColors.redGradient1,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: borderColor ?? Colors.transparent),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppText(
              text: text,
              color: textColor ?? AppColors.white,
              fontSize: fontSize ?? 15.dp,
              fontWeight: FontWeight.w600,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(width: 10),
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Image.asset(
                IconsAsset.nextIcon,
                scale: 5,
                color: iconColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
