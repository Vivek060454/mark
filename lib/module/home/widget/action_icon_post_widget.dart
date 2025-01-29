import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/app_colors.dart';

import '../../../widgets/app_text.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';

class ActionIconInPost extends StatelessWidget {
  final String icon;
  final bool favoriteIcon;
  final String total;
  final Function onTapIcon;
  final Function onTapTotal;
  final double height;
  final double width;
final Color? iconColor;
  const ActionIconInPost({
    super.key,
    required this.icon,
    required this.total,
    required this.onTapIcon,
    required this.onTapTotal, required this.height, required this.width,  this.favoriteIcon=false,
     this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconWidget(
          imageColor: iconColor,
          image: icon,
          onTap: () {
            onTapIcon();
          },
          height: height,
          width: width
        ),
        SizedBox(
          height: 4.dp,
        ),
        MyRippleEffectWidget(
          onTap: () {
            onTapTotal();
          },
          child: AppText(
            text: total,
            fontWeight: FontWeight.w400,
            fontSize: 14.dp,
            color: favoriteIcon?AppColors.primaryColor1:AppColors.black
          ),
        )
      ],
    );
  }
}
