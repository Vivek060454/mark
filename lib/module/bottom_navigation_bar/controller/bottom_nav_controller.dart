import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/assets.dart';

class BottomNavController extends GetxController {
  RxBool isKeyboardOpen = false.obs;
  RxBool isCameraScreenOpen = false.obs;
  late PageController pageController;

  RxList<String> bottomImage = <String>[
    IconsAsset.house,
    IconsAsset.dashboard,
    IconsAsset.mark1,
    IconsAsset.execution,
    IconsAsset.connect,

  ].obs;
  RxList<String> bottomTabName = <String>[
    "HOME",
    "DASHBOARD",
    "MARK",
    "EXECUTION",
    "CONNECT",
  ].obs;
}
