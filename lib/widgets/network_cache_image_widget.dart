import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/app_colors.dart';

Widget roundNetworkCacheImgWidget({
  required String imageUrl,
  BoxFit? fit,
  double? height,
  double? borderRadius,
  double? width,
  Widget Function(BuildContext, String)? placeholder,
  Widget Function(BuildContext, String, Object)? errorWidget,
}) {
  return Container(
    height: height ?? 80,
    width: width ?? 80,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: AppColors.white,
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? height ?? 80.dp),
      child: CachedNetworkImage(
        fit: fit ?? BoxFit.cover,
        height: height ?? 80,
        width: width ?? 80,
        imageUrl: imageUrl,
        placeholder: placeholder ??
            (context, url) => Container(
                  height: height ?? 80,
                  width: width ?? 80,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                ),
        errorWidget: errorWidget ??
            (context, error, stackTrace) => SizedBox(
                  height: height ?? 80,
                  width: width ?? 80,
                  child: Icon(
                    Icons.broken_image,
                    size: 50,
                    color: AppColors.white,
                  ),
                ),
      ),
    ),
  );
}

Widget squareNetworkCacheImgWidget({
  required String imageUrl,
  BoxFit? fit,
  double? radius,
  double? height,
  BorderRadiusGeometry? borderRadius,
  double? width,
  Widget Function(BuildContext, String)? placeholder,
  Widget Function(BuildContext, String, Object)? errorWidget,
}) {
  return Container(
    height: height ?? 80,
    width: width ?? 80,
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: borderRadius ?? BorderRadius.circular(radius ?? 0),
    ),
    child: ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(radius ?? 0),
      child: CachedNetworkImage(
        fit: fit ?? BoxFit.cover,
        height: height ?? 80,
        width: width ?? 80,
        imageUrl: imageUrl,
        placeholder: placeholder ??
            (context, url) => Container(
                  height: height ?? 80,
                  width: width ?? 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(radius ?? 0),
                  ),
                ),
        errorWidget: errorWidget ??
            (context, error, stackTrace) => SizedBox(
                  height: height ?? 80,
                  width: width ?? 80,
                  child: Icon(
                    Icons.broken_image,
                    size: 50,
                    color: AppColors.white,
                  ),
                ),
      ),
    ),
  );
}

Widget squareFileImage({
  required String imageUrl,
  BoxFit? fit,
  double? radius,
  BorderRadiusGeometry? borderRadius,
  double? height,
  double? width,
  Widget Function(BuildContext, String)? placeholder,
  Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
}) {
  return Container(
    height: height ?? 80,
    width: width ?? 80,
    decoration: BoxDecoration(
      color: AppColors.black.withOpacity(0.3),
      borderRadius: borderRadius ?? BorderRadius.circular(radius ?? 0),
    ),
    child: ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(radius ?? 0),
      child: Image.file(
        File(imageUrl),
        fit: fit ?? BoxFit.cover,
        height: height ?? 80,
        width: width ?? 80,
        errorBuilder: errorBuilder ??
            (context, error, stackTrace) => SizedBox(
                  height: height ?? 80,
                  width: width ?? 80,
                  child: Icon(
                    Icons.broken_image,
                    size: 50,
                    color: AppColors.white,
                  ),
                ),
      ),
    ),
  );
}
