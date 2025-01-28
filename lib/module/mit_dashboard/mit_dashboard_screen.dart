import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_appBar.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import '../home/widget/home_summary_detail_widget.dart';
import '../home/widget/menu_option_widget.dart';
import 'controller/mit_dashboard_controller.dart';
import '../../helper/shared_preference.dart';
import '../../helper/snackbar_helper.dart';
import '../../model/ou_dashboard_data_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../utils/navigation/navigation.dart';

class MitDashboardScreen extends StatefulWidget {
  const MitDashboardScreen({super.key});

  @override
  State<MitDashboardScreen> createState() => _MitDashboardScreenState();
}

class _MitDashboardScreenState extends State<MitDashboardScreen> {
  final MitDashboardController mitDashboardController = Get.find();
  late ScrollController _scrollController;
  int _currentIndex = 0; // Track the current index
  bool _isApiCalled = false; // Flag to prevent multiple API calls

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mitDashboardController.currentHeight.value =
          MediaQuery.of(context).size.height * 0.38;
    });

    // Call the predefined API for "Global" at initial load (index 0)
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall(index: 0));
    _scrollController = ScrollController();

    // Add a listener to the scroll controller
    _scrollController.addListener(() {
      // Get the index of the item in the center of the screen
      double middlePosition = _scrollController.position.pixels + (MediaQuery.of(context).size.height / 2);
      int currentIndex = (_scrollController.position.pixels / 100).floor(); // Assuming 100 is the height of each item in the list

      // Update current index when the item in the middle changes
      if (_currentIndex != currentIndex) {
        setState(() {
          _currentIndex = currentIndex;
        });

        // Call the API when the current index reaches position 1, 2, or 3 (excluding index 0)
        if (!_isApiCalled && _currentIndex > 0 && _currentIndex <= 3) {
          apiCall(index: _currentIndex);
        }
      }
    });
  }

  // API call function based on the selected index
  Future<void> apiCall({required int index}) async {
    setState(() {
      _isApiCalled = true;
    });

    // Call API based on the selected index
    print("API is called for index $index");

    // Simulate an API call delay (e.g., network request)
    await Future.delayed(Duration(seconds: 2));

    // Call the respective API based on index
    if (index == 0) {
      // Predefined API call for "Global" data
      await mitDashboardController.getOuApi();
    } else if (index == 1) {
      // await mitDashboardController.getInswaApi();
    } else if (index == 2) {
      // await mitDashboardController.getBotherApi();
    } else if (index == 3) {
      // await mitDashboardController.getUnitApi();
    }

    // Reset API called state after the API call completes
    setState(() {
      _isApiCalled = false;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
              child: HomeScoreCardDetail(
                animatedContainer: true,
              ),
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
                  child: (mitDashboardController.ouDashboardModel.value.data ?? [])
                      .isEmpty
                      ? const CircularLoader()
                      : Column(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 55),
                          child: ListView.builder(
                            scrollDirection: Axis.vertical,
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            itemCount: (mitDashboardController.ouDashboardModel.value.data?.length ?? 0) +1,
                            controller: _scrollController,
                            itemBuilder: (context, index) {
                              // If there is data, we need to make sure index 0 is always the heading.
                              // So, if index is 0, we show the heading; otherwise, we show the data from API.
                              String displayText = (index == 0)
                                  ? getHeadingText(index) // Get heading text for index 0
                                  : (index - 1 >= 0 && (index - 1) < (mitDashboardController.ouDashboardModel.value.data?.length ?? 0))
                                  ? mitDashboardController.ouDashboardModel.value.data![index - 1].name ?? '' // Show data from API starting at index 1
                                  : '';
                        
                              bool isSelected = index == _currentIndex;
                        
                              return Center(
                                child: AppText(
                                  text: displayText,
                                  fontSize: isSelected ? 18 : 16,
                                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                                  color: isSelected ? Colors.blue : AppColors.grey,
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

  // Helper function to get the heading text for index 0
  String getHeadingText(int index) {
    switch (index) {
      case 0:
        return 'Global';
      case 1:
        return 'Inswa';
      case 2:
        return 'Bother';
      case 3:
        return 'Unit';
      default:
        return '';
    }
  }
}
