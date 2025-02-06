import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';

class BottomNavController extends GetxController {
  RxBool isKeyboardOpen = false.obs;
  RxBool isCameraScreenOpen = false.obs;
  late PageController pageController;

  RxList<String> bottomImage = <String>[
    IconsAsset.home,
    IconsAsset.myMarkNew,
    IconsAsset.dashboardNew,
    IconsAsset.photos,
    IconsAsset.profileNew,
  ].obs;
  RxList<String> bottomTabName = <String>[
    AppString().home,
    AppString().myMark,
    AppString().dashboard,
    AppString().photos,
    AppString().explore,
  ].obs;
}
