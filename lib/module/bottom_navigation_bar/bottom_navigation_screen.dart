import 'dart:developer';
import 'dart:io';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/module/Notification/controller/notification_controller.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/camera_module/controller/camera_controller.dart';
import 'package:mark_app/module/connect_hub/connect_hub_screen.dart';
import 'package:mark_app/module/executions/controller/executions_controller.dart';
import 'package:mark_app/module/executions/screen/executions_screen.dart';
import 'package:mark_app/module/home/home_screen.dart';
import 'package:mark_app/module/camera_module/screen/face_detect_camera_screen.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/mit_first_screen.dart';
import 'package:mark_app/module/mit/screen/summary_screen.dart';
import 'package:mark_app/module/mit_dashboard/mit_dashboard_screen.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:upgrader/upgrader.dart';

import '../../helper/internet_helper_realtime_controller.dart';
import '../home/controller/animation_controller.dart';
import '../home/controller/home_controller.dart';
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
  final NotificationController _notificationController =
      Get.put(NotificationController());
  final MitDashboardController mitDashboardController =
      Get.put(MitDashboardController());
  final HomeController homeController = Get.put(HomeController());
  final ScrollingAnimationController scrollingAnimationController =
      Get.put(ScrollingAnimationController());

  final ExecutionsController _executionsController =
      Get.put(ExecutionsController());
  final CameraControllerX _cameraControllerX = Get.put(CameraControllerX());
  final MitController mitController = Get.find();
  final NetworkController networkController = Get.put(NetworkController());
  final NotificationController notificationController = Get.put(NotificationController());


  @override
  void initState() {
    super.initState();
    RxInt selectedTab = 0.obs;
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
        return AppColors.dashboardColor;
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
        physics: selectedTab.value == 0
            ? AppSharedPreference.getRoleId == 2
                ? const NeverScrollableScrollPhysics()
                : const ClampingScrollPhysics()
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
              extendBody: true,
                resizeToAvoidBottomInset: false,
                backgroundColor: AppColors.white,
                bottomNavigationBar: buildMyNavBar(context),
                floatingActionButton: MyRippleEffectWidget(
                  onTap: () {
                    selectedTab.value = 2;
                  },
                  child: Container(

                    decoration:  const BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white,
                          blurRadius: 0,
                          spreadRadius: 0,
                        )
                      ],
                    ),
                    child:IconWidget(
                      image: IconsAsset.global,
                      height: MediaQuery.of(context).size.width * 0.18,
                      width: MediaQuery.of(context).size.width * 0.18,
                    ),

                  ),
                ),
                floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

                body: UpgradeAlert(
                  upgrader:
                      Upgrader(durationUntilAlertAgain: const Duration(seconds: 2)),
                  dialogStyle: Platform.isIOS
                      ? UpgradeDialogStyle.cupertino
                      : UpgradeDialogStyle.material,
                  barrierDismissible: false,
                  showIgnore: false,
                  showLater: false,
                  child: Obx(
                    () => Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        selectedTab.value == 0
                            ? const HomeScreen()
                            : selectedTab.value == 1
                                // && mitController.roleId.value
                                //         ? SummaryScreen()
                                //         : selectedTab.value == 2
                                ? mitController.roleId.value
                                    ? const MitFirstScreen()
                                    : const MitFirstScreen()
                                : selectedTab.value == 2
                                    ? const MitDashboardScreen()
                                    : selectedTab.value == 3
                                        ? const ExecutionsScreen()
                                        : const ConnectHubScreen(),

                      ],
                    ),
                  ),
                )),
          ),
        ],
      ),
    );
  }

  // Widget buildMyNavBar(BuildContext context) {
  //   return  Stack(
  //     alignment: Alignment.center,
  //     children: [
  //       Container(
  //         margin: EdgeInsets.only(bottom: 5),
  //         height: 70.dp,
  //         padding: EdgeInsets.symmetric(horizontal: 10.dp),
  //         decoration: BoxDecoration(
  //           color: AppColors.white,
  //           // borderRadius: BorderRadius.circular(15),
  //         ),
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceAround,
  //           children: List.generate(
  //             bottomNavController.bottomTabName.length,
  //                 (index) {
  //               return Expanded(
  //                 child: Column(
  //                   children: [
  //                     Container(
  //                       height: 3.dp,
  //                       decoration: BoxDecoration(
  //                           color: index == selectedTab.value
  //                               ? _getColorForTab(index)
  //                               : AppColors.white,
  //                           borderRadius:
  //                           const BorderRadius.only(
  //                               bottomRight:
  //                               Radius.circular(8),
  //                               bottomLeft:
  //                               Radius.circular(8))),
  //                     ),
  //                     Container(
  //                       height: 60.dp,
  //                       // width: 60.dp,
  //                       margin: EdgeInsets.only(
  //                         right: index ==
  //                             bottomNavController
  //                                 .bottomTabName
  //                                 .length -
  //                                 1
  //                             ? 0
  //                             : 8.dp,
  //                       ),
  //
  //                       decoration: BoxDecoration(
  //                         borderRadius:
  //                         BorderRadius.circular(10),
  //                         // border: Border(
  //                         //     top: BorderSide(
  //                         //       color: index == selectedTab.value
  //                         //           ? Colors.blue
  //                         //           : AppColors.white,
  //                         //       width: 2.0,
  //                         //     ),
  //                         //     bottom: BorderSide.none,
  //                         //     left: BorderSide.none,
  //                         //     right: BorderSide.none),
  //                         // color: index == selectedTab.value ? AppColors.primaryColor : AppColors.white,
  //                       ),
  //                       child: MyRippleEffectWidget(
  //                         borderRadius: 10,
  //                         splashColor: AppColors.hintTextColor
  //                             .withOpacity(0.2),
  //                         onTap: () {
  //                           selectedTab.value = index;
  //                         },
  //                         child: Column(
  //                           mainAxisAlignment:
  //                           MainAxisAlignment.end,
  //                           crossAxisAlignment:
  //                           CrossAxisAlignment.center,
  //                           children: [
  //                             IconWidget(
  //                               image: bottomNavController
  //                                   .bottomImage[index],
  //                               height: 24.dp,
  //                               width: 24.dp,
  //                             ),
  //                             SizedBox(height: 5.dp),
  //                             AppText(
  //                               text: bottomNavController
  //                                   .bottomTabName[index],
  //                               fontSize:
  //                               selectedTab.value == index
  //                                   ? 12.dp
  //                                   : 10.dp,
  //                               maxLines: 1,
  //                               decoration:
  //                               TextDecoration.none,
  //                               overflow:
  //                               TextOverflow.ellipsis,
  //                               color:
  //                               AppColors.bottomTextColor,
  //                             ),
  //                             const SizedBox(height: 3),
  //                           ],
  //                         ),
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               );
  //             },
  //           ),
  //         ),
  //       ),
  //       Positioned(
  //         bottom: 0,
  //         child: Obx(() {
  //           if (!networkController.isConnected.value) {
  //             return Container(
  //               height: 15.dp,
  //               width: MediaQuery.of(context).size.width,
  //               decoration: BoxDecoration(
  //                   color: AppColors.primaryColor1),
  //               child: Center(
  //                 child: AppText(
  //                   text: 'No connection',
  //                   fontSize: 11.dp,
  //                   color: AppColors.white,
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //             );
  //           } else if (networkController
  //               .showBackOnline.value) {
  //             Future.delayed(Duration(seconds: 3), () {
  //               networkController.showBackOnline.value =
  //               false;
  //             });
  //             return Container(
  //               height: 15.dp,
  //               width: MediaQuery.of(context).size.width,
  //               decoration:
  //               BoxDecoration(color: Colors.green),
  //               child: Center(
  //                 child: AppText(
  //                   text: 'Back online',
  //                   fontSize: 11.dp,
  //                   color: Colors.white,
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //             );
  //           } else {
  //             return SizedBox.shrink(); // Hide the message
  //           }
  //         }),
  //       )
  //     ],
  //   );
  // }
  Widget buildMyNavBar(BuildContext context) {
    List<int> tabKeys = bottomNavController.bottomTabName.keys.toList(); // Extract custom indices

    return Container(

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2), // Semi-transparent background
        boxShadow: [
          BoxShadow(
            color: AppColors.outlineColor.withOpacity(0.1),
            blurRadius: 3,
            spreadRadius: 3,
          )
        ],
      ),
      child: Stack(
        children: [
          AnimatedBottomNavigationBar.builder(
             height: MediaQuery.of(context).size.height * 0.07,
            itemCount: tabKeys.length,
            tabBuilder: (int index, bool isActive) {
              int actualIndex = tabKeys[index]; // Map to actual custom index
              final color = isActive ? Colors.blue : AppColors.bottomTextColor;

              return Padding(
                                padding: actualIndex==1?EdgeInsets.only(right: MediaQuery.of(context).size.width * 0.025):actualIndex==3?EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.025):EdgeInsets.zero,

              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconWidget(
                      image: bottomNavController.bottomImage[actualIndex]??'',
                      height: 24.dp,
                      width: 24.dp,
                    ),
                    // SizedBox(height: 5.dp),
                    AppText(
                      text: bottomNavController.bottomTabName[actualIndex]??'',
                      fontSize: selectedTab.value == index ? 12.dp : 10.dp,
                      maxLines: 1,
                      fontWeight:actualIndex == selectedTab.value? FontWeight.w600: FontWeight.w400,
                      decoration: TextDecoration.none,
                      overflow: TextOverflow.ellipsis,
                      color: AppColors.bottomTextColor,
                    ),
                    const SizedBox(height: 3),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      height: 3.dp,
                      decoration: BoxDecoration(
                          color: actualIndex == selectedTab.value
                              ? _getColorForTab(actualIndex)
                              : AppColors.white,
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8))),
                    ),
                  ],
                ),
              );
            },
            // backgroundColor: Colors.white,
            activeIndex: tabKeys.indexOf(selectedTab.value),
            gapLocation: GapLocation.center,
            leftCornerRadius: 0,
            rightCornerRadius: 0,

            notchSmoothness: NotchSmoothness.smoothEdge,

            onTap: (index) {

                int actualIndex = tabKeys[index];
                selectedTab.value = actualIndex;

            },
          ),

      Positioned(
              bottom: 0,
              child: Obx(() {
                if (!networkController.isConnected.value) {
                  return Container(
                    height: 13.dp,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        color: AppColors.primaryColor1),
                    child: Center(
                      child: AppText(
                        text: AppString().noInternetConnection,
                        fontSize: 9.dp,
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                } else if (networkController
                    .showBackOnline.value) {
                  Future.delayed(Duration(seconds: 3), () {
                    networkController.showBackOnline.value =
                    false;
                  });
                  return Container(
                    height: 13.dp,
                    width: MediaQuery.of(context).size.width,
                    decoration:
                    BoxDecoration(color: Colors.green),
                    child: Center(
                      child: AppText(
                        text: AppString().backOnline,
                        fontSize: 9.dp,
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
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// RxInt selectedTab = 0.obs;
//
// class BottomNavigationScreen extends StatefulWidget {
//   final int initialTabIndex;
//   final bool showAlternateScreen;
//
//   const BottomNavigationScreen(
//       {super.key, this.initialTabIndex = 0, this.showAlternateScreen = false});
//
//   @override
//   State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
// }
//
// class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
//   // Keeping all your existing controller definitions
//   final BottomNavController bottomNavController = Get.find();
//   final ProfileController _profileController = Get.put(ProfileController());
//   final MitDashboardController mitDashboardController =
//       Get.put(MitDashboardController());
//   final HomeController homeController = Get.put(HomeController());
//   final ExecutionsController _executionsController =
//       Get.put(ExecutionsController());
//   final ExecutionsController executionsController =
//       Get.put(ExecutionsController());
//   final CameraControllerX _cameraControllerX = Get.put(CameraControllerX());
//   final MitController mitController = Get.find();
//   final NetworkController networkController = Get.put(NetworkController());
//
//   @override
//   void initState() {
//     super.initState();
//     bottomNavController.pageController = PageController(initialPage: 1);
//     mitController.getRole();
//     WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
//   }
//
//   apiCall() async {
//     await mitController.getChannelDataApi();
//   }
//
//   Color _getColorForTab(int index) {
//     switch (index) {
//       case 0:
//         return AppColors.primaryColor1;
//       case 1:
//         return AppColors.secondaryColor;
//       case 2:
//         return AppColors.markColor;
//       case 3:
//         return AppColors.executionColor;
//       case 4:
//         return AppColors.connectColor;
//       default:
//         return AppColors.white;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => PageView(
//         controller: bottomNavController.pageController,
//         scrollDirection: Axis.horizontal,
//         physics: selectedTab.value == 0
//             ? const ClampingScrollPhysics()
//             : const NeverScrollableScrollPhysics(),
//         children: [
//           PopScope(
//             canPop: false,
//             onPopInvokedWithResult: (didPop, result) {
//               if (!didPop) {
//                 bottomNavController.pageController.animateToPage(
//                   1,
//                   duration: const Duration(milliseconds: 400),
//                   curve: Curves.easeInOut,
//                 );
//               }
//             },
//             child: const FaceDetectCameraScreen(),
//           ),
//           PopScope(
//             canPop: false,
//             onPopInvokedWithResult: (didPop, result) {
//               if (!didPop) {
//                 if (selectedTab.value != 0) {
//                   selectedTab.value = 0;
//                 } else {
//                   SystemNavigator.pop();
//                 }
//               }
//             },
//             child: Scaffold(
//               resizeToAvoidBottomInset: false,
//               backgroundColor: AppColors.white,
//               body: Obx(
//                 () => Stack(
//                   alignment: Alignment.bottomCenter,
//                   children: [
//                     _buildCurrentScreen(),
//
//                     // Updated Bottom Navigation Bar
//                     Stack(
//                       alignment: Alignment.topCenter,
//                       children: [
//                         Container(
//                           height: 80,
//                           // Increased height
//                           margin: const EdgeInsets.only(bottom: 5),
//                           padding: const EdgeInsets.symmetric(horizontal: 24),
//                           // Added horizontal padding
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.2),
//                                 spreadRadius: 1,
//                                 blurRadius: 10,
//                               ),
//                             ],
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Expanded(
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     _buildNavItem(
//                                         0, 'Home', Icons.article_outlined),
//                                     _buildNavItem(
//                                         1, 'My Mark', Icons.bookmark_outline),
//                                   ],
//                                 ),
//                               ),
//                               const SizedBox(width: 60),
//                               // Space for center button
//                               Expanded(
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     _buildNavItem(2, 'Photos',
//                                         Icons.photo_library_outlined),
//                                     _buildNavItem(
//                                         3, 'Explore', Icons.explore_outlined),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//
//                         // Updated Center Globe Button
//                         Transform.translate(
//                           offset: const Offset(0, -30),
//                           // Adjusted offset
//                           child: GestureDetector(
//                             onTap: () {
//                               // Add your center button logic here
//                             },
//                             child: Container(
//                               padding: const EdgeInsets.all(1),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 shape: BoxShape.circle,
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.grey.withOpacity(0.2),
//                                     spreadRadius: 1,
//                                     blurRadius: 10,
//                                   ),
//                                 ],
//                               ),
//                               child: Container(
//                                 padding: const EdgeInsets.all(12),
//                                 decoration: const BoxDecoration(
//                                   color: Colors.orange,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: const Icon(
//                                   Icons.public,
//                                   color: Colors.white,
//                                   size: 28,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//
//                         // Network Status Bar
//                         Positioned(
//                           bottom: 0,
//                           child: _buildNetworkStatus(context),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildNavItem(int index, String label, IconData icon) {
//     final isSelected = selectedTab.value == index;
//
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//
//         // Icon and Label
//         InkWell(
//           onTap: () => selectedTab.value = index,
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(
//                 icon,
//                 color: isSelected ? Colors.blue : Colors.grey,
//                 size: 24,
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 label,
//                 style: TextStyle(
//                   color: isSelected ? Colors.blue : Colors.grey,
//                   fontSize: 12,
//                   fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         // Selection Indicator
//         const SizedBox(height: 2),
//         Container(
//           height: 3.dp,
//           width: 50,
//           decoration: BoxDecoration(
//               color: index == selectedTab.value
//                   ? _getColorForTab(index)
//                   : AppColors.white,
//               borderRadius: const BorderRadius.only(
//                   bottomRight: Radius.circular(8),
//                   bottomLeft: Radius.circular(8))),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildCurrentScreen() {
//     return selectedTab.value == 0
//         ? const HomeScreen()
//         : selectedTab.value == 1
//             ? const MitDashboardScreen()
//             : selectedTab.value == 2
//                 ? mitController.roleId.value
//                     ? const SummaryScreen()
//                     : const MitFirstScreen()
//                 : selectedTab.value == 3
//                     ? const ExecutionsScreen()
//                     : const ConnectHubScreen();
//   }
//
//   Widget _buildNetworkStatus(BuildContext context) {
//     return Obx(() {
//       if (!networkController.isConnected.value) {
//         return Container(
//           height: 15,
//           width: MediaQuery.of(context).size.width,
//           color: AppColors.primaryColor1,
//           child: const Center(
//             child: Text(
//               'No connection',
//               style: TextStyle(
//                 fontSize: 11,
//                 color: Colors.white,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         );
//       } else if (networkController.showBackOnline.value) {
//         Future.delayed(const Duration(seconds: 3), () {
//           networkController.showBackOnline.value = false;
//         });
//         return Container(
//           height: 15,
//           width: MediaQuery.of(context).size.width,
//           color: Colors.green,
//           child: const Center(
//             child: Text(
//               'Back online',
//               style: TextStyle(
//                 fontSize: 11,
//                 color: Colors.white,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         );
//       }
//       return const SizedBox.shrink();
//     });
//   }
// }
// import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// RxInt selectedTab = 0.obs;
//
// class BottomNavigationScreen extends StatefulWidget {
//   final int initialTabIndex;
//   final bool showAlternateScreen;
//
//   const BottomNavigationScreen(
//       {super.key, this.initialTabIndex = 0, this.showAlternateScreen = false});
//
//   @override
//   State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
// }
//
// class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
//   // Keeping all your existing controller definitions
//   final BottomNavController bottomNavController = Get.find();
//   final ProfileController _profileController = Get.put(ProfileController());
//   final MitDashboardController mitDashboardController =
//       Get.put(MitDashboardController());
//   final HomeController homeController = Get.put(HomeController());
//   final ExecutionsController _executionsController =
//       Get.put(ExecutionsController());
//   final ExecutionsController executionsController =
//       Get.put(ExecutionsController());
//   final CameraControllerX _cameraControllerX = Get.put(CameraControllerX());
//   final MitController mitController = Get.find();
//   final NetworkController networkController = Get.put(NetworkController());
//
//   // Define icons list
//   final List<IconData> iconList = [
//     Icons.article_outlined, // Home
//     Icons.bookmark_outline, // My Mark
//     Icons.photo_library_outlined, // Photos
//     Icons.explore_outlined, // Explore
//   ];
//
//   // Define labels list
//   final List<String> labelList = ['Home', 'My Mark', 'Photos', 'Explore'];
//
//   @override
//   void initState() {
//     super.initState();
//     bottomNavController.pageController = PageController(initialPage: 1);
//     mitController.getRole();
//     WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
//   }
//
//   apiCall() async {
//     await mitController.getChannelDataApi();
//   }
//
//   Color _getColorForTab(int index) {
//     switch (index) {
//       case 0:
//         return AppColors.primaryColor1;
//       case 1:
//         return AppColors.secondaryColor;
//       case 2:
//         return AppColors.markColor;
//       case 3:
//         return AppColors.executionColor;
//       case 4:
//         return AppColors.connectColor;
//       default:
//         return AppColors.white;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => PageView(
//         controller: bottomNavController.pageController,
//         scrollDirection: Axis.horizontal,
//         physics: selectedTab.value == 0
//             ? const ClampingScrollPhysics()
//             : const NeverScrollableScrollPhysics(),
//         children: [
//           PopScope(
//             canPop: false,
//             onPopInvokedWithResult: (didPop, result) {
//               if (!didPop) {
//                 bottomNavController.pageController.animateToPage(
//                   1,
//                   duration: const Duration(milliseconds: 400),
//                   curve: Curves.easeInOut,
//                 );
//               }
//             },
//             child: const FaceDetectCameraScreen(),
//           ),
//           PopScope(
//             canPop: false,
//             onPopInvokedWithResult: (didPop, result) {
//               if (!didPop) {
//                 if (selectedTab.value != 0) {
//                   selectedTab.value = 0;
//                 } else {
//                   SystemNavigator.pop();
//                 }
//               }
//             },
//             child: Scaffold(
//               resizeToAvoidBottomInset: false,
//               backgroundColor: AppColors.white,
//
//               // Add Floating Action Button
//               floatingActionButton: FloatingActionButton(
//                 elevation: 8,
//                 backgroundColor: Colors.orange,
//                 child: Container(
//                   width: 60,
//                   height: 60,
//                   decoration: const BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Colors.orange,
//                   ),
//                   child: const Icon(
//                     Icons.public,
//                     color: Colors.white,
//                     size: 28,
//                   ),
//                 ),
//                 onPressed: () {
//                   // Add your center button logic here
//                 },
//               ),
//               floatingActionButtonLocation:
//                   FloatingActionButtonLocation.centerDocked,
//
//               // Implement AnimatedBottomNavigationBar
//               bottomNavigationBar: Stack(
//                 alignment: Alignment.bottomCenter,
//                 children: [
//                   AnimatedBottomNavigationBar.builder(
//                     itemCount: iconList.length,
//                     tabBuilder: (int index, bool isActive) {
//                       return Column(
//                         mainAxisSize: MainAxisSize.min,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           // Selection Indicator
//                           // Container(
//                           //   height: 3,
//                           //   width: 60,
//                           //   margin: const EdgeInsets.only(bottom: 8),
//                           //   decoration: BoxDecoration(
//                           //     color:
//                           //         isActive ? Colors.blue : Colors.transparent,
//                           //     borderRadius: const BorderRadius.only(
//                           //       bottomLeft: Radius.circular(3),
//                           //       bottomRight: Radius.circular(3),
//                           //     ),
//                           //   ),
//                           // ),
//                           Icon(
//                             iconList[index],
//                             size: 24,
//                             color: isActive ? Colors.blue : Colors.grey,
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             labelList[index],
//                             style: TextStyle(
//                               color: isActive ? Colors.blue : Colors.grey,
//                               fontSize: 12,
//                               fontWeight: isActive
//                                   ? FontWeight.w500
//                                   : FontWeight.normal,
//                             ),
//                           ),
//                           const SizedBox(height: 2),
//
//                           Container(
//                             height: 3.dp,
//                             width: 50,
//                             decoration: BoxDecoration(
//                                 color: index == selectedTab.value
//                                     ? _getColorForTab(index)
//                                     : AppColors.white,
//                                 borderRadius: const BorderRadius.only(
//                                     bottomRight: Radius.circular(8),
//                                     bottomLeft: Radius.circular(8))),
//                           ),
//                         ],
//                       );
//                     },
//                     activeIndex: selectedTab.value,
//                     gapLocation: GapLocation.center,
//                     notchSmoothness: NotchSmoothness.smoothEdge,
//                     // leftCornerRadius: 32,
//                     // rightCornerRadius: 32,
//                     height: 80,
//                     backgroundColor: Colors.white,
//                     shadow: BoxShadow(
//                       offset: const Offset(0, -1),
//                       blurRadius: 10,
//                       spreadRadius: 1,
//                       color: Colors.grey.withOpacity(0.2),
//                     ),
//                     onTap: (index) {
//                       selectedTab.value = index;
//                     },
//                   ),
//
//                   // Network Status
//                   Positioned(
//                     bottom: 0,
//                     child: _buildNetworkStatus(context),
//                   ),
//                 ],
//               ),
//
//               body: Obx(() => _buildCurrentScreen()),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCurrentScreen() {
//     return selectedTab.value == 0
//         ? const HomeScreen()
//         : selectedTab.value == 1
//             ? const MitDashboardScreen()
//             : selectedTab.value == 2
//                 ? mitController.roleId.value
//                     ? const SummaryScreen()
//                     : const MitFirstScreen()
//                 : selectedTab.value == 3
//                     ? const ExecutionsScreen()
//                     : const ConnectHubScreen();
//   }
//
//   Widget _buildNetworkStatus(BuildContext context) {
//     return Obx(() {
//       if (!networkController.isConnected.value) {
//         return Container(
//           height: 15,
//           width: MediaQuery.of(context).size.width,
//           color: AppColors.primaryColor1,
//           child: const Center(
//             child: Text(
//               'No connection',
//               style: TextStyle(
//                 fontSize: 11,
//                 color: Colors.white,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         );
//       } else if (networkController.showBackOnline.value) {
//         Future.delayed(const Duration(seconds: 3), () {
//           networkController.showBackOnline.value = false;
//         });
//         return Container(
//           height: 15,
//           width: MediaQuery.of(context).size.width,
//           color: Colors.green,
//           child: const Center(
//             child: Text(
//               'Back online',
//               style: TextStyle(
//                 fontSize: 11,
//                 color: Colors.white,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         );
//       }
//       return const SizedBox.shrink();
//     });
//   }
// }
