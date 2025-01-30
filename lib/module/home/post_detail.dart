import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mark_app/module/home/widget/menu_option_widget.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';

import '../../helper/shared_preference.dart';
import '../../utils/app_colors.dart';
import '../../widgets/app_text.dart';
import '../../widgets/network_cache_image_widget.dart';

class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({super.key});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppBar(
              elevation: 0,
              actions: const [MenuOption()],
              backgroundColor: AppColors.white,
              title: AppText(
                text: AppString.post,
                fontSize: 16.dp,
                fontWeight: FontWeight.w400,
                fontFamily: AppString.tcccFontFamilyName,
              ),
              leading: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: SvgPicture.asset(
                  fit: BoxFit.scaleDown,
                  IconsAsset.back,
                ),
              ),
            )),
      ),
      body: Column(
        children: [],
      ),
    );
  }
}
