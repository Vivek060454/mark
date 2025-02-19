import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/strings_utils.dart';

import '../../helper/number_formatter.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../widgets/app_text.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/ripple_effect_widget.dart';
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
    mitDashboardController.currentStep.value = 0;
    mitDashboardController.header.value = AppString().global;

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
        onVerticalDragUpdate: (details) {
          mitDashboardController.currentHeight.value -= details.delta.dy * 20; // More sensitive to small drags
          mitDashboardController.currentHeight.value = mitDashboardController.currentHeight.value.clamp(minHeight, maxHeight);
          _scrollController.jumpTo(1.0);
        },
        onVerticalDragEnd: (details) {
          double midPoint = minHeight + (maxHeight - minHeight) * 0.1;
          if (mitDashboardController.currentHeight.value < midPoint) {
            mitDashboardController.currentHeight.value = minHeight;
          } else {
            mitDashboardController.currentHeight.value = maxHeight;
          }
        },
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                text: NumberFormatter().formatNumber(
                                    mitDashboardController.totalExecution.value ??
                                        0),
                                fontWeight: FontWeight.w600,
                                fontSize: 26.dp,
                                fontFamily: AppString.tcccFontFamilyName,
                                color: AppColors.primaryColor1,
                              ),
                              mitDashboardController.currentStep.value==-0?const SizedBox():     MyRippleEffectWidget(
                                onTap: (){
                                  fetchInitialData();
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.redMediumShadeColor,
                                    borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: const AppText(text: 'Reset',color: AppColors.primaryColor1,),
                                ),
                              )
                            ],
                          ),
                          Center(
                            child: IconWidget(
                              image: IconsAsset.worldMap,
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
                  onVerticalDragUpdate: (details) {
                    mitDashboardController.currentHeight.value -= details.delta.dy * 20; // More sensitive to small drags
                    mitDashboardController.currentHeight.value = mitDashboardController.currentHeight.value.clamp(minHeight, maxHeight);
                    _scrollController.jumpTo(1.0);
                  },
                  onVerticalDragEnd: (details) {
                    double midPoint = minHeight + (maxHeight - minHeight) * 0.1;
                    if (mitDashboardController.currentHeight.value < midPoint) {
                      mitDashboardController.currentHeight.value = minHeight;
                    } else {
                      mitDashboardController.currentHeight.value = maxHeight;
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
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
                        top: Radius.circular(32),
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
                                    Container(
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      height: 36.dp,
                                      width: MediaQuery.of(context).size.width,
                                      decoration: BoxDecoration(
                                          color: AppColors.containerBgColor,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Center(
                                        child: AppText(
                                          text: mitDashboardController
                                              .header.value,
                                          fontFamily: AppString.aBeeZeeFont,
                                          fontSize: 18.dp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.black1TextColor,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 0),
                                        child: ListView.builder(
                                          // physics: mitDashboardController.currentHeight.value ==
                                          //     MediaQuery.of(context).size.height * 0.30
                                          //     ? NeverScrollableScrollPhysics()
                                          //     : ScrollPhysics(),
                                          padding: const EdgeInsets.only(bottom: 86,left: 2,right: 2),
                                          scrollDirection: Axis.vertical,
                                          // padding: const EdgeInsets.symmetric(
                                          //     horizontal: 2),
                                          itemCount: (mitDashboardController
                                                  .ouDashboardModel
                                                  .value
                                                  .data
                                                  ?.length ??
                                              0),
                                          itemBuilder: (context, index) {
                                            bool isSelected = index ==
                                                mitDashboardController
                                                    .currentIndex.value;

                                            return MyRippleEffectWidget(
                                              onTap: () {
                                                mitDashboardController
                                                    .onItemTapped(
                                                        index,
                                                        mitDashboardController
                                                                .ouDashboardModel
                                                                .value
                                                                .data?[index]
                                                                .id ??
                                                            0);

                                                if (mitDashboardController
                                                        .currentStep.value <=
                                                    4) {
                                                  mitDashboardController
                                                          .header.value =
                                                      mitDashboardController
                                                              .ouDashboardModel
                                                              .value
                                                              .data?[index]
                                                              .name ??
                                                          '0';
                                                }
                                              },
                                              child: Container(
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 8),
                                                child: Center(
                                                  child: AppText(
                                                    text: mitDashboardController
                                                            .ouDashboardModel
                                                            .value
                                                            .data?[index]
                                                            .name ??
                                                        '',
                                                    fontFamily: AppString.aBeeZeeFont,                                                    fontSize: 18.dp,
                                                    textAlign: TextAlign.center,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors
                                                        .black1TextColor,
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


}
