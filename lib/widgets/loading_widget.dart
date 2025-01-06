import 'package:flutter/material.dart';
import 'package:mark_app/utils/app_colors.dart';

Widget loadingWidget({Color? color}) {
  return Center(
    child: CircularProgressIndicator(
      color: color ?? AppColors.primaryColor,
    ),
  );
}
