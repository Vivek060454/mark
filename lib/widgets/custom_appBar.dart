import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/widgets/app_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.backGroundColor,
    this.title,
    this.leading,
    this.leadingIconColor,
    this.action,
    this.centerTitle,
    this.lightArrow,
    this.elevation,
    this.titleWidget,
    this.leadingWidth,
    this.showProfile,
    this.shadowColor,
    this.bottom,
    this.appBarSize,
    this.borderColor,
    this.automaticallyImplyLeading,
  });

  final Color? backGroundColor;
  final Color? shadowColor;
  final Color? borderColor;
  final Color? leadingIconColor;
  final String? title;
  final bool? showProfile;
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget>? action;
  final double? elevation;
  final double? leadingWidth;
  final double? appBarSize;
  final bool? centerTitle;
  final bool? automaticallyImplyLeading;
  final bool? lightArrow;
  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(80.dp),
      child: AppBar(
        backgroundColor: backGroundColor ?? AppColors.primaryColor1,
        title:


        titleWidget ?? AppText(
          text: title ?? '',
          fontWeight: FontWeight.w500,
          fontSize: 17.dp,
          color: AppColors.white,
          textAlign: TextAlign.center,
          letterSpacing: 0.5,
        ),
        surfaceTintColor: AppColors.white,
        foregroundColor: AppColors.white,
        automaticallyImplyLeading: automaticallyImplyLeading ?? true,
        leading: leading,
        actions:
        (showProfile ?? true) ? [
          IconButton(
            onPressed: () {
              Get.toNamed(Routes.profile);
            },
            icon: const Icon(Icons.person),
          )
        ] :
        action,
        elevation: elevation ?? 0,
        centerTitle: centerTitle ?? false,
        // shadowColor: shadowColor ?? AppColors.white,
        leadingWidth: leadingWidth,
        bottom: bottom,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(appBarSize ?? 58);
}
