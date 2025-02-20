import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/strings_utils.dart';

import '../../helper/number_formatter.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../widgets/app_text.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/tag_line_loader.dart';
import '../home/widget/menu_option_widget.dart';
import 'controller/mit_dashboard_controller.dart';

class MitDashboardScreen extends StatefulWidget {
  const MitDashboardScreen({super.key});

  @override
  State<MitDashboardScreen> createState() => _MitDashboardScreenState();
}

class _MitDashboardScreenState extends State<MitDashboardScreen> {
  final MitDashboardController mitDashboardController = Get.find();
  final ScrollController _scrollController = ScrollController();
  final FixedExtentScrollController _controller = FixedExtentScrollController();

  // int _currentIndex = 0;
  // int _currentStep = 0;
  // String header='Global';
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
    mitDashboardController.currentIndex.value = 0;
    mitDashboardController.currentMap.value="Global";
    // mitDashboardController.currentStep.value = 0;
    // mitDashboardController.header.value = AppString().global;

    mitDashboardController.getOuApi();
  }

  @override
  Widget build(BuildContext context) {
    final double minHeight = MediaQuery.of(context).size.height * 0.38;
    final double maxHeight = MediaQuery.of(context).size.height * 0.88;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(MediaQuery.of(context).size.height*0.07),

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
              elevation: 0,
              actions: const [MenuOption()],
              backgroundColor: AppColors.white,
              leadingWidth: MediaQuery.of(context).size.width * 0.15,
              title: AppText(
                text: AppString().markIsLive,
                fontSize: 20.dp,
                fontWeight: FontWeight.w600,
                color: AppColors.bottomTextColor,
                fontFamily: AppString.tcccFontFamilyName
              )),
        ),
      ),
      body: GestureDetector(
        // onVerticalDragUpdate: (details) {
        //   mitDashboardController.currentHeight.value -= details.delta.dy * 20; // More sensitive to small drags
        //   mitDashboardController.currentHeight.value = mitDashboardController.currentHeight.value.clamp(minHeight, maxHeight);
        //   _scrollController.jumpTo(1.0);
        // },
        // onVerticalDragEnd: (details) {
        //   double midPoint = minHeight + (maxHeight - minHeight) * 0.1;
        //   if (mitDashboardController.currentHeight.value < midPoint) {
        //     mitDashboardController.currentHeight.value = minHeight;
        //   } else {
        //     mitDashboardController.currentHeight.value = maxHeight;
        //   }
        // },
        child: Stack(
          children: [
            Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Obx(
                      () => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text:
                                '${mitDashboardController.header.value} ${AppString().executions}',
                            fontWeight: FontWeight.w400,
                            fontSize: 12.dp,
                          ),
                          AppText(
                            text: NumberFormatter().formatNumber(
                                mitDashboardController.totalExecution.value ??
                                    0),
                            fontWeight: FontWeight.w600,
                            fontSize: 26.dp,
                            fontFamily: AppString.tcccFontFamilyName,
                            color: AppColors.primaryColor1,
                          ),
                          Center(
                            child: IconWidget(
                              image: getRegionImage(mitDashboardController.currentMap.value),
                              width: MediaQuery.of(context).size.width,
                              height: MediaQuery.of(context).size.height * 0.32,
                            ),
                          )
                        ],
                      ),
                    ))),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Obx(
                () => GestureDetector(
                  // onVerticalDragUpdate: (details) {
                  //   mitDashboardController.currentHeight.value -= details.delta.dy * 20; // More sensitive to small drags
                  //   mitDashboardController.currentHeight.value = mitDashboardController.currentHeight.value.clamp(minHeight, maxHeight);
                  //   _scrollController.jumpTo(1.0);
                  // },
                  // onVerticalDragEnd: (details) {
                  //   double midPoint = minHeight + (maxHeight - minHeight) * 0.1;
                  //   if (mitDashboardController.currentHeight.value < midPoint) {
                  //     mitDashboardController.currentHeight.value = minHeight;
                  //   } else {
                  //     mitDashboardController.currentHeight.value = maxHeight;
                  //   }
                  // },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        mitDashboardController.currentIndex.value==0?Container():
                        IconWidget(image: IconsAsset.backRound,onTap: (){
                          mitDashboardController.currentIndex.value=0;
                          mitDashboardController.currentMap.value="Global";
                        },),
                        AppText(text:mitDashboardController.currentIndex.value==0? 'Use the dropdown to interact':"Click a region or use the dropdown to interact",

                        fontSize: 12.dp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black4TextColor,
                        )
                      ],
                    ),
                        SizedBox(height: MediaQuery.of(context).size.height * 0.01,),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          // margin: EdgeInsets.symmetric(horizontal: 16),
                          height: mitDashboardController.currentHeight.value,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                offset: const Offset(0, -1),
                                blurRadius: 2,
                                spreadRadius: 0,
                              ),
                            ],
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(15),
                            ),
                          ),
                          child: mitDashboardController.isOuLoading.value
                              ? const CircularLoader()
                              : (mitDashboardController.ouDashboardModel.value.data ??
                                          [])
                                      .isEmpty
                                  ? Center(
                                      child: AppText(
                                      text: AppString().noDataFound,
                                      fontSize: 16.dp,
                                      fontWeight: FontWeight.w400,
                                    ))
                                  : Padding(
                                      padding: const EdgeInsets.only(top: 16,left: 16,right: 16),
                                      child: Column(
                                        children: [
                                          // Container(
                                          //   margin: const EdgeInsets.symmetric(
                                          //       vertical: 8),
                                          //   height: 36.dp,
                                          //   width: MediaQuery.of(context).size.width,
                                          //   decoration: BoxDecoration(
                                          //       color: AppColors.containerBgColor,
                                          //       borderRadius:
                                          //           BorderRadius.circular(10)),
                                          //   child: Center(
                                          //     child: AppText(
                                          //       text: mitDashboardController
                                          //           .header.value,
                                          //       fontFamily: AppString.aBeeZeeFont,
                                          //       fontSize: 18.dp,
                                          //       fontWeight: FontWeight.w400,
                                          //       color: AppColors.black1TextColor,
                                          //     ),
                                          //   ),
                                          // ),
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.only(bottom: 0),
                                              child: ListWheelScrollView.useDelegate(
                                                controller: FixedExtentScrollController(
                                                  initialItem: mitDashboardController.currentIndex.value,
                                                ),
                                                itemExtent: 50, // Adjust item height
                                                diameterRatio: 2,
                                                perspective: 0.002,
                                                physics: const FixedExtentScrollPhysics(),
                                                onSelectedItemChanged: (index) {
                                                  mitDashboardController.currentIndex.value = index;
                                                  mitDashboardController.currentMap.value=mitDashboardController.ouDashboardModel.value.data?[index].name??"";
                                                },
                                                childDelegate: ListWheelChildBuilderDelegate(
                                                  childCount: mitDashboardController.ouDashboardModel.value.data?.length ?? 0,
                                                  builder: (context, index) {
                                                    bool isSelected = index == mitDashboardController.currentIndex.value;
                                                    var item = mitDashboardController.ouDashboardModel.value.data?[index];

                                                    return GestureDetector(
                                                      onTap: () {
                                                        mitDashboardController.onItemTapped(
                                                          index,
                                                          item?.id ?? 0,
                                                          item?.name ?? '',
                                                        );
                                                        mitDashboardController.currentIndex.value = index;
                                                      },
                                                      child: Container(
                                                        height: 36.dp,
                                                        padding: const EdgeInsets.symmetric(horizontal: 32),
                                                        margin: const EdgeInsets.symmetric(vertical: 8),
                                                        decoration: BoxDecoration(
                                                          color: isSelected ? AppColors.containerBgColor : AppColors.white,
                                                          borderRadius: BorderRadius.circular(10),
                                                        ),
                                                        child: Center(
                                                          child: Row(
                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                            children: [
                                                              AppText(
                                                                text: item?.name ?? '',
                                                                fontFamily: AppString.aBeeZeeFont,
                                                                fontSize: 18.dp,
                                                                textAlign: TextAlign.center,
                                                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                                                                color: isSelected
                                                                    ? AppColors.bottomTextColor
                                                                    : AppColors.black4TextColor,
                                                              ),
                                                              AppText(
                                                                text: '${item?.totalExecutions ?? 0}',
                                                                fontFamily: AppString.aBeeZeeFont,
                                                                fontSize: 18.dp,
                                                                textAlign: TextAlign.center,
                                                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                                                                color: isSelected
                                                                    ? AppColors.bottomTextColor
                                                                    : AppColors.black4TextColor,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          )

                                        ],
                                      ),
                                    ),
                        ),
                      ],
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
  String getRegionImage(String regionName) {
    switch (regionName) {
      case "Global":
        return "assets/map/Global.svg";
      case "INSWA":
        return "assets/map/Global.svg";

      case "AFR":
        return "assets/map/Global.svg";

      case "NAOU":
        return "assets/map/Global.svg";

      case "LATAM":
        return "assets/map/la.svg";

      case "EME":
        return "assets/map/Global.svg";

      case "ASP":
        return "assets/map/Global.svg";

      case "JSK":
        return "assets/map/Global.svg";

      case "GCM":
        return "assets/map/Global.svg";

      case "EUR":
        return "assets/map/Global.svg";

      default:
        return "assets/map/Global.svg";

    }
  }



}
