import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavController extends GetxController {
  RxBool isKeyboardOpen = false.obs;
  RxBool isCameraScreenOpen = false.obs;
  RxInt selectedTab = 0.obs;
  late PageController pageController;

  RxList<IconData> bottomImage = <IconData>[
    Icons.home_outlined,
    Icons.dashboard_outlined,
    Icons.document_scanner_outlined,
    Icons.image_outlined,
    Icons.people_outlined,
  ].obs;
  RxList<String> bottomTabName = <String>[
    "Home",
    "Dashboard",
    "MIT",
    "Execution",
    "Connect",
  ].obs;
}
