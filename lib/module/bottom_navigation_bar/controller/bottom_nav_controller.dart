import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/assets.dart';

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
    "Home",
    "My Mark",
    "Dashboard",
    "Photos",
    "Explore",
  ].obs;
}
