import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../helper/number_formatter.dart';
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
  int _currentStep = 0; // Track the current step (1 to 4)
String header='Global';
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mitDashboardController.currentHeight.value =
          MediaQuery.of(context).size.height * 0.38;
      fetchInitialData();
    });
  }

  void fetchInitialData() {
    mitDashboardController.getOuApi();
  }

  void fetchDataForStep(int index, int id) {
    switch (_currentStep) {
      case 1:
        mitDashboardController.getCountryApi(id);
        break;
      case 2:
        mitDashboardController.getThirdApi(id);
        break;
      case 3:
        mitDashboardController.getFourthApi(id);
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
      backgroundColor: AppColors.white,

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            leadingWidth: MediaQuery.of(context).size.width * 0.15,
            title: AppText(text: 'MARK is Live',fontSize: 20.dp,fontWeight: FontWeight.w600,color: AppColors.bottomTextColor ,fontFamily: 'TCCC-UnityText',)
          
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
                top: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Obx(()=>Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      AppText(text: '$header executions',fontWeight: FontWeight.w400,fontSize: 12.dp,),
                      AppText(text: NumberFormatter().formatNumber(mitDashboardController.totalExecution.value??0),fontWeight: FontWeight.w600,fontSize: 26.dp,fontFamily: 'TCCC-UnityText',color: AppColors.primaryColor1,),

                      const IconWidget(image: IconsAsset.worldMap)

                    ],
                  ),)
                )),
            
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Obx(
                () => GestureDetector(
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
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: mitDashboardController.currentHeight.value,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2), // Shadow color
                          offset: Offset(0, -1), // The offset of the shadow (move it upwards)
                          blurRadius: 2, // The blur radius of the shadow
                          spreadRadius: 0, // How much the shadow spreads
                        ),
                      ],
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    child:mitDashboardController.isOuLoading.value?CircularLoader(): (mitDashboardController.ouDashboardModel.value.data ??
                                [])
                            .isEmpty
                        ? Center(child:  AppText(text: 'No Data Found',fontSize: 16.dp,fontWeight: FontWeight.w400,))
                        : Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Container(
                                  margin: EdgeInsets.symmetric(vertical: 8),
                                  height: 36.dp,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: AppColors.containerBgColor,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Center(
                                    child: AppText(
                                      text: header,
                                      fontFamily: 'ABeeZee',
                                      fontSize: 18.dp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.black1TextColor,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 55),
                                    child: ListView.builder(
                                      scrollDirection: Axis.vertical,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2),
                                      itemCount: (mitDashboardController
                                              .ouDashboardModel
                                              .value
                                              .data
                                              ?.length ??
                                          0),
                                      itemBuilder: (context, index) {
                                        bool isSelected = index == _currentIndex;

                                        return MyRippleEffectWidget(
                                          onTap: () {

                                            onItemTapped(
                                                index,
                                                mitDashboardController
                                                        .ouDashboardModel
                                                        .value
                                                        .data?[index]
                                                        .id ??
                                                    0);

                                            if(_currentStep<=4){
                                              header= mitDashboardController
                                                  .ouDashboardModel
                                                  .value
                                                  .data?[index]
                                                  .name ??
                                                  '0';
                                            }
                                          },
                                          child: Container(
                                            margin: const EdgeInsets.symmetric(vertical: 8),
                                            child: Center(
                                              child: AppText(
                                                text: mitDashboardController
                                                        .ouDashboardModel
                                                        .value
                                                        .data?[index]
                                                        .name ??
                                                    '',
                                                fontFamily: 'ABeeZee',
                                                fontSize: 18.dp,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors.black1TextColor,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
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

  void onItemTapped(int index, int id) {
    setState(() {
      _currentIndex = index;
      log('gh//${index}');
      // Change the header text based on the selected index
      _currentStep++; // Increment to next step
      fetchDataForStep(index, id); // Trigger appropriate API based on the step
    });
  }
}
