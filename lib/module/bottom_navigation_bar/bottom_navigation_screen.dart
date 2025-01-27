import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/camera_module/controller/camera_controller.dart';
import 'package:mark_app/module/connect_hub/connect_hub_screen.dart';
import 'package:mark_app/module/executions/controller/executions_controller.dart';
import 'package:mark_app/module/executions/screen/executions_screen.dart';
import 'package:mark_app/module/home/home_screen.dart';
import 'package:mark_app/module/camera_module/screen/face_detect_camera_screen.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/congratulations_screen.dart';
import 'package:mark_app/module/mit/screen/mit_first_screen.dart';
import 'package:mark_app/module/mit/screen/mit_form_screen.dart';
import 'package:mark_app/module/mit/screen/summary_screen.dart';
import 'package:mark_app/module/mit_dashboard/mit_dashboard_screen.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../helper/internet_helper_realtime_controller.dart';
import '../home/controller/animation_controller.dart';
import '../home/controller/home_controller.dart';
import '../mit/screen/mit_form_screen.dart';
import '../mit_dashboard/controller/mit_dashboard_controller.dart';

RxInt selectedTab = 0.obs;

class BottomNavigationScreen extends StatefulWidget {
  final int initialTabIndex;
  final bool showAlternateScreen;

  const BottomNavigationScreen(
      {super.key, this.initialTabIndex = 0, this.showAlternateScreen = false});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  final BottomNavController bottomNavController = Get.find();
  final ProfileController _profileController = Get.put(ProfileController());
  final MitDashboardController mitDashboardController = Get.put(MitDashboardController());
  final HomeController homeController = Get.put(HomeController());
  final ScrollingAnimationController scrollingAnimationController = Get.put(ScrollingAnimationController());


  final ExecutionsController _executionsController =
      Get.put(ExecutionsController());
  final ExecutionsController executionsController =
      Get.put(ExecutionsController());
  final CameraControllerX _cameraControllerX = Get.put(CameraControllerX());
  final MitController mitController = Get.find();
final NetworkController networkController=Get.put(NetworkController());
  @override
  void initState() {
    super.initState();
    bottomNavController.pageController = PageController(initialPage: 1);
    mitController.getRole();
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());

    log('show alternate screen getRole- ${mitController.roleId.value}');
  }

  apiCall() async {
    await mitController.getChannelDataApi();
  }

  Color _getColorForTab(int index) {
    switch (index) {
      case 0:
        return AppColors.primaryColor1;
      case 1:
        return AppColors.secondaryColor;
      case 2:
        return AppColors.markColor;
      case 3:
        return AppColors.executionColor;
      case 4:
        return AppColors.connectColor;
      default:
        return AppColors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    log('getRole id:: ${mitController.roleId.value} ${AppSharedPreference.getRoleId}');

    bottomNavController.isKeyboardOpen.value =
        MediaQuery.of(context).viewInsets.bottom > 0;
    return Obx(
      () => PageView(
        controller: bottomNavController.pageController,
        scrollDirection: Axis.horizontal,
        physics: selectedTab.value == 0?
          AppSharedPreference.getRoleId == 2?const NeverScrollableScrollPhysics():
             const ClampingScrollPhysics()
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
            child: const FaceDetectCameraScreen(),
            // child: const FaceDetectCameraScreen(
            //   fromMitForm: false,
            // ),
          ),
          PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop) {
                if (selectedTab.value != 0) {
                  selectedTab.value = 0;
                } else {
                  SystemNavigator.pop();
                }
              }
            },
            child: Scaffold(
              resizeToAvoidBottomInset: false,
              backgroundColor: AppColors.white,
              body: Obx(()=>

                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      selectedTab.value == 0
                          ? const HomeScreen()
                          : selectedTab.value == 1
                          ? const MitDashboardScreen()
                          : selectedTab.value == 2
                      // && mitController.roleId.value
                      //         ? SummaryScreen()
                      //         : selectedTab.value == 2
                          ? mitController.roleId.value
                          ? const SummaryScreen()
                          : const MitFirstScreen()
                          : selectedTab.value == 3
                          ? const ExecutionsScreen()
                          : const ConnectHubScreen(),
                      Stack(
                        alignment: Alignment.center,
                        children: [

                          Container(
                            margin: EdgeInsets.only(bottom: 5),
                            height: 70.dp,
                            padding: EdgeInsets.symmetric(horizontal: 10.dp),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              // borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: List.generate(
                                bottomNavController.bottomTabName.length,
                                    (index) {
                                  return Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 3.dp,
                                          decoration: BoxDecoration(
                                              color: index == selectedTab.value
                                                  ? _getColorForTab(index)
                                                  : AppColors.white,
                                              borderRadius: const BorderRadius.only(
                                                  bottomRight: Radius.circular(8),
                                                  bottomLeft: Radius.circular(8))),
                                        ),
                                        Container(
                                          height: 60.dp,
                                          // width: 60.dp,
                                          margin: EdgeInsets.only(
                                            right: index ==
                                                bottomNavController
                                                    .bottomTabName.length -
                                                    1
                                                ? 0
                                                : 8.dp,
                                          ),

                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            // border: Border(
                                            //     top: BorderSide(
                                            //       color: index == selectedTab.value
                                            //           ? Colors.blue
                                            //           : AppColors.white,
                                            //       width: 2.0,
                                            //     ),
                                            //     bottom: BorderSide.none,
                                            //     left: BorderSide.none,
                                            //     right: BorderSide.none),
                                            // color: index == selectedTab.value ? AppColors.primaryColor : AppColors.white,
                                          ),
                                          child: MyRippleEffectWidget(
                                            borderRadius: 10,
                                            splashColor: AppColors.hintTextColor
                                                .withOpacity(0.2),
                                            onTap: () {
                                              selectedTab.value = index;
                                            },
                                            child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.end,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              children: [
                                                IconWidget(
                                                  image: bottomNavController
                                                      .bottomImage[index],
                                                  // height: 11.dp,
                                                ),
                                                SizedBox(height: 5.dp),
                                                AppText(
                                                  text: bottomNavController
                                                      .bottomTabName[index],
                                                  fontSize:
                                                  selectedTab.value == index
                                                      ? 12.dp
                                                      : 10.dp,
                                                  maxLines: 1,
                                                  decoration: TextDecoration.none,
                                                  overflow: TextOverflow.ellipsis,
                                                  color: AppColors.bottomTextColor,
                                                ),
                                                const SizedBox(height: 3),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            child: Obx(() {
                              if (!networkController.isConnected.value) {
                                return Container(
                                  height: 15.dp,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(color: AppColors.primaryColor1),
                                  child: Center(
                                    child: AppText(
                                      text: 'No connection',
                                      fontSize: 11.dp,
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                );
                              } else if (networkController.showBackOnline.value) {
                                Future.delayed(Duration(seconds: 3), () {
                                  networkController.showBackOnline.value = false;
                                });
                                return Container(
                                  height: 15.dp,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(color: Colors.green),
                                  child: Center(
                                    child: AppText(
                                      text: 'Back online',
                                      fontSize: 11.dp,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                );
                              } else {
                                return SizedBox.shrink(); // Hide the message
                              }
                            }),
                          )

                        ],
                      ),
                    ],
                  ),
              )
            ),
          ),
        ],
      ),
    );
  }
}
