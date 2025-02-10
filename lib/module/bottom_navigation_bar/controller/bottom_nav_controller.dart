import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';

class BottomNavController extends GetxController {
  RxBool isKeyboardOpen = false.obs;
  RxBool isCameraScreenOpen = false.obs;
  late PageController pageController;

  Map<int, String> bottomImage = {
    0: IconsAsset.home,
    1: IconsAsset.myMarkNew,
    3: IconsAsset.photos,   // Custom index
    4: IconsAsset.profileNew, // Custom index
  };

  Map<int, String> bottomTabName = {
    0: AppString().home,
    1: AppString().myMark,
    3: AppString().photos,  // Custom index
    4: AppString().explore, // Custom index
  };

}
