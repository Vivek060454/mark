import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';

import '../../../widgets/app_text.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';

class ActionIconInPost extends StatelessWidget {
  final String icon;
  final String total;
  final Function onTapIcon;
  final Function onTapTotal;

  const ActionIconInPost({
    super.key,
    required this.icon,
    required this.total,
    required this.onTapIcon,
    required this.onTapTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconWidget(
          image: icon,
          onTap: () {
            onTapIcon();
          },
          height: 16.dp,
          width: 16.dp,
        ),
        SizedBox(
          height: 6.dp,
        ),
        MyRippleEffectWidget(
          onTap: () {
            onTapTotal();
          },
          child: AppText(
            text: total,
            fontWeight: FontWeight.w400,
            fontSize: 16,
            color: Colors.grey,
          ),
        )
      ],
    );
  }
}
