import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../helper/shared_preference.dart';
import '../../helper/snackbar_helper.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../utils/navigation/navigation.dart';
import '../../widgets/app_text.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/ripple_effect_widget.dart';
import '../../widgets/tag_line_loader.dart';
import '../home/widget/home_summary_detail_widget.dart';
import '../home/widget/menu_option_widget.dart';
import 'controller/mit_dashboard_controller.dart';

class MitDashboardScreen extends StatefulWidget {
  const MitDashboardScreen({super.key});

  @override
  State<MitDashboardScreen> createState() => _MitDashboardScreenState();
}

class _MitDashboardScreenState extends State<MitDashboardScreen> {
  final MitDashboardController mitDashboardController = Get.find();
  late ScrollController _scrollController;
  int _currentIndex = 0; // Track the current index
  int _currentStep = 1; // Track the current step (1 to 4)

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mitDashboardController.currentHeight.value =
          MediaQuery.of(context).size.height * 0.38;
      fetchInitialData(); // Start by calling the first API
    });
  }

  // Fetch initial data (Step 1)
  void fetchInitialData() {
    mitDashboardController.getOuApi();
  }

  // Fetch next data (Step 2, 3, or 4)
  void fetchDataForStep(int index) {
    switch (_currentStep) {
      case 1:
        // mitDashboardController.fetchStep2Data(index); // Trigger Step 2 API
        break;
      case 2:
        // mitDashboardController.fetchStep3Data(index); // Trigger Step 3 API
        break;
      case 3:
        // mitDashboardController.fetchStep4Data(index); // Trigger Step 4 API
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double minHeight = MediaQuery.of(context).size.height * 0.38;
    final double maxHeight = MediaQuery.of(context).size.height * 0.88;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            leadingWidth: MediaQuery.of(context).size.width * 0.15,
            title: Center(
              child: HomeScoreCardDetail(animatedContainer: true),
            ),
            leading: AppSharedPreference.getRoleId == 2
                ? const SizedBox()
                : MyRippleEffectWidget(
              onTap: () {
                if (AppSharedPreference.getRoleId == 2) {
                  AppSnackBar.showSnackBar(
                    title: 'Error',
                    backgroundColor: AppColors.red,
                    message: "You don't have access",
                  );
                  return;
                }
                Get.toNamed(Routes.postGalleryScreen);
              },
              child: IconWidget(
                padding: const EdgeInsets.all(4),
                image: IconsAsset.editCircle,
                height: 24.dp,
                width: 24.dp,
              ),
            ),
          ),
        ),
      ),
      body: GestureDetector(
        onVerticalDragUpdate: (details) {
          setState(() {
            mitDashboardController.currentHeight.value -= details.delta.dy;
            if (mitDashboardController.currentHeight.value < minHeight) {
              mitDashboardController.currentHeight.value = minHeight;
            }
            if (mitDashboardController.currentHeight.value > maxHeight) {
              mitDashboardController.currentHeight.value = maxHeight;
            }
          });
        },
        onVerticalDragEnd: (details) {
          setState(() {
            if (mitDashboardController.currentHeight.value <
                (maxHeight + minHeight) / 2) {
              mitDashboardController.currentHeight.value = minHeight;
            } else {
              mitDashboardController.currentHeight.value = maxHeight;
            }
          });
        },
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Obx(
                    () => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: mitDashboardController.currentHeight.value,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                  ),
                  child: (mitDashboardController.ouDashboardModel.value.data ??
                      [])
                      .isEmpty
                      ? const CircularLoader()
                      : Column(
                    children: [
                      // Display the current header (Step Header)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: AppText(
                          text: getHeadingText(_currentIndex),
                          fontSize: 18.dp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 55),
                          child: ListView.builder(
                            scrollDirection: Axis.vertical,
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            itemCount: (mitDashboardController
                                .ouDashboardModel.value.data?.length ??
                                0) +
                                1,
                            controller: _scrollController,
                            itemBuilder: (context, index) {
                              bool isSelected = index == _currentIndex;
                              if (index == 0) {
                                return Center(
                                  child: AppText(
                                    text: "Global",
                                    fontSize: isSelected ? 18 : 16,
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w600,
                                    color: isSelected
                                        ? Colors.blue
                                        : AppColors.grey,
                                  ),
                                );
                              }
                              return Center(
                                child: AppText(
                                  text: mitDashboardController
                                      .ouDashboardModel.value
                                      .data?[index]
                                      .name ??
                                      '',
                                  fontSize: isSelected ? 18 : 16,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w600,
                                  color: isSelected
                                      ? Colors.blue
                                      : AppColors.grey,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper function to get the heading text for the selected index
  String getHeadingText(int index) {
    switch (index) {
      case 0:
        return 'Global';
      case 1:
        return 'Step 2 - Inswa';
      case 2:
        return 'Step 3 - Bother';
      case 3:
        return 'Step 4 - Unit';
      default:
        return '';
    }
  }

  // Helper function to handle item selection and API calls
  void onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
      // Change the header text based on the selected index
      _currentStep++; // Increment to next step
      fetchDataForStep(index); // Trigger appropriate API based on the step
    });
  }
}
