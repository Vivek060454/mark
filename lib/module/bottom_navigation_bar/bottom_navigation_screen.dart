import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/connect_hub/connect_hub_screen.dart';
import 'package:mark_app/module/executions/controller/executions_controller.dart';
import 'package:mark_app/module/executions/executions_screen.dart';
import 'package:mark_app/module/home/home_screen.dart';
import 'package:mark_app/module/mit/screen/face_detect_camera_screen.dart';
import 'package:mark_app/module/mit/screen/mit_form_screen.dart';
import 'package:mark_app/module/mit_dashboard/mit_dashboard_screen.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  final BottomNavController bottomNavController = Get.find();
  final ProfileController _profileController = Get.put(ProfileController());
  final ExecutionsController _executionsController = Get.put(ExecutionsController());

  @override
  void initState() {
    super.initState();
    bottomNavController.pageController = PageController(initialPage: 1); // Start on Bottom Nav
  }

  @override
  Widget build(BuildContext context) {
    bottomNavController.isKeyboardOpen.value = MediaQuery.of(context).viewInsets.bottom > 0;
    return Obx(
      () => PageView(
        controller: bottomNavController.pageController,
        scrollDirection: Axis.horizontal,
        physics: bottomNavController.selectedTab.value == 0
            ? const ClampingScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        children: [
          PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop) {
                bottomNavController.pageController.animateToPage(
                  1,
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                );
              }
            },
            child: const FaceDetectCameraScreen(fromMitForm: false,),
          ),
          PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop) {
                if (bottomNavController.selectedTab.value != 0) {
                  bottomNavController.selectedTab.value = 0;
                } else {
                  SystemNavigator.pop();
                }
              }
            },
            child: Scaffold(
              resizeToAvoidBottomInset: false,
              backgroundColor: AppColors.white,
              body: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  bottomNavController.selectedTab.value == 0
                      ? const HomeScreen()
                      : bottomNavController.selectedTab.value == 1
                          ? const MitDashboardScreen()
                          : bottomNavController.selectedTab.value == 2
                              ? const MitFormScreen()
                              : bottomNavController.selectedTab.value == 3
                                  ? const ExecutionsScreen()
                                  : const ConnectHubScreen(),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        height: 70.dp,
                        padding: EdgeInsets.symmetric(horizontal: 10.dp),
                        decoration: BoxDecoration(
                          color: AppColors.bottomBarGreyColor,
                          // borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: List.generate(
                            bottomNavController.bottomTabName.length,
                            (index) {
                              return Expanded(
                                child: Container(
                                  height: 60.dp,
                                  // width: 60.dp,
                                  margin: EdgeInsets.only(
                                    right: index == bottomNavController.bottomTabName.length - 1 ? 0 : 8.dp,
                                  ),

                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: index == bottomNavController.selectedTab.value
                                        ? AppColors.primaryColor
                                        : AppColors.white,
                                  ),
                                  child: MyRippleEffectWidget(
                                    borderRadius: 10,
                                    splashColor: AppColors.hintTextColor.withOpacity(0.2),
                                    onTap: () {
                                      bottomNavController.selectedTab.value = index;
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          bottomNavController.bottomImage[index],
                                          size: 25,
                                          color: bottomNavController.selectedTab.value == index
                                              ? AppColors.white
                                              : AppColors.hintTextColor,
                                        ),
                                        SizedBox(height: 5.dp),
                                        AppText(
                                          text: bottomNavController.bottomTabName[index],
                                          fontSize: 13,
                                          decoration: TextDecoration.none,
                                          color: bottomNavController.selectedTab.value == index
                                              ? AppColors.white
                                              : AppColors.textFieldBorderColor,
                                        ),
                                        const SizedBox(height: 3),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
