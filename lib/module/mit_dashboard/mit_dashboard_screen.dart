import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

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
  FixedExtentScrollController scrollController = FixedExtentScrollController();

  @override
  void initState() {
    super.initState();
    scrollController = FixedExtentScrollController(
        initialItem: mitDashboardController.currentIndex.value);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      mitDashboardController.currentHeight.value =
          MediaQuery.of(context).size.height * 0.38;
      fetchInitialData();
      scrollToTop();
    });
  }

  void fetchInitialData() {
    mitDashboardController.currentIndex.value = 0;
    mitDashboardController.currentMap.value = AppString().global;
    mitDashboardController.currentStep.value = 0;
    // mitDashboardController.header.value = AppString().global;

    mitDashboardController.getOuApi();


  }

  void scrollToTop() {
    scrollController.animateToItem(
      0, // Scroll to first item
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    mitDashboardController.currentIndex.value = 0; // Update selected index
    mitDashboardController.currentMap.value =
        mitDashboardController.ouDashboardModel.value.data?.first.name ?? "";
    mitDashboardController
        .currentId.value =0;
  }

  @override
  Widget build(BuildContext context) {
    final double minHeight = MediaQuery.of(context).size.height * 0.38;
    final double maxHeight = MediaQuery.of(context).size.height * 0.88;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize:
        Size.fromHeight(MediaQuery.of(context).size.height * 0.07),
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
                  fontFamily: AppString.tcccFontFamilyName)),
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
                            '${mitDashboardController.currentStep.value == 0 ? mitDashboardController.header.value : mitDashboardController.currentMap.value} ${AppString().executions}',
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
                              image: getRegionImage(
                                  mitDashboardController.currentMap.value),
                              // imageColor: mitDashboardController.currentIndex.value == 0
                              //     ? null
                              //     : mitDashboardController.currentMap.value == AppString().jsk
                              //     ? null // Don't apply color if it's "jsk"
                              //     : getRegionColor(mitDashboardController.currentMap.value),                              width: MediaQuery.of(context).size.width,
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
                            mitDashboardController.currentStep.value == 0
                                ? Container()
                                :
                            MyRippleEffectWidget(
                              onTap: () {
                                fetchInitialData();
                                scrollToTop();
                              },
                              child: Row(
                                children: [
                                  IconWidget(
                                    image: IconsAsset.backRound,
                                  ),
                                  SizedBox(
                                    width: 5.dp,
                                  ),
                                  AppText(
                                    text: "Go Back",
                                    fontSize: 14.dp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryColor1,
                                  )
                                ],
                              ),
                            ),


                            mitDashboardController.currentStep.value != 0
                                ? Container()
                                : MyRippleEffectWidget(
                              onTap: () {
                                if(mitDashboardController.currentIndex.value==0){

                                }
                                else{
                                  mitDashboardController.onItemTapped(
                                      mitDashboardController
                                          .currentIndex.value,
                                      mitDashboardController
                                          .currentId.value,
                                      mitDashboardController
                                          .currentMap.value);}
                              },
                              child: Row(
                                children: [
                                  AppText(
                                    text: "Country Level",
                                    fontSize: 14.dp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.green,
                                  ),
                                  SizedBox(
                                    width: 5.dp,
                                  ),
                                  IconWidget(
                                    image: IconsAsset.roundRigthCircle,
                                    onTap: () {},
                                  ),
                                ],
                              ),
                            ),
                            // AppText(
                            //   text: mitDashboardController.currentIndex.value ==
                            //           0
                            //       ? AppString().useTheDropdownToInteract
                            //       : AppString()
                            //           .clickARegionOrUseTheDropdownToInteract,
                            //   fontSize: 14.dp,
                            //   fontWeight: FontWeight.w400,
                            //   color: AppColors.black4TextColor,
                            // )
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.01,
                        ),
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
                              : (mitDashboardController
                              .ouDashboardModel.value.data ??
                              [])
                              .isEmpty
                              ? Center(
                              child: AppText(
                                text: AppString().noDataFound,
                                fontSize: 16.dp,
                                fontWeight: FontWeight.w400,
                              ))
                              : Padding(
                            padding: const EdgeInsets.only(
                                top: 16, left: 16, right: 16),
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

                                Table(
                                  children: [
                                    TableRow(children: [
                                      Align(
                                        alignment: Alignment.topLeft,
                                        child: AppText(
                                          text: mitDashboardController
                                              .currentStep
                                              .value ==
                                              0
                                              ? ''
                                              : mitDashboardController
                                              .currentMap.value,
                                          fontFamily:
                                          AppString.aBeeZeeFont,
                                          fontSize: 18.dp,
                                          textAlign: TextAlign.left,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors
                                              .black4TextColor,
                                        ),
                                      ),
                                      Center(
                                        child: AppText(
                                          text: 'Users',
                                          fontFamily:
                                          AppString.aBeeZeeFont,
                                          fontSize: 18.dp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors
                                              .black4TextColor,
                                        ),
                                      ),
                                      Align(
                                        alignment: Alignment.topRight,
                                        child: AppText(
                                          text: 'Execution',
                                          fontFamily:
                                          AppString.aBeeZeeFont,
                                          fontSize: 18.dp,
                                          textAlign: TextAlign.right,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors
                                              .black4TextColor,
                                        ),
                                      ),
                                    ])
                                  ],
                                ),

                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        bottom: 0),
                                    child: ListWheelScrollView
                                        .useDelegate(
                                      // controller: FixedExtentScrollController(
                                      //   initialItem: mitDashboardController.currentIndex.value,
                                      // ),
                                      controller: scrollController,
                                      // Use persistent controller

                                      itemExtent: 50,
                                      // Adjust item height
                                      diameterRatio:
                                      mitDashboardController
                                          .currentStep
                                          .value ==
                                          0
                                          ? 2
                                          : 9.5,
                                      perspective: 0.002,
                                      physics:
                                      const FixedExtentScrollPhysics(),
                                      onSelectedItemChanged: (index) {
                                        if (mitDashboardController
                                            .currentStep.value ==
                                            0) {
                                          mitDashboardController
                                              .currentIndex
                                              .value = index;
                                          mitDashboardController
                                              .currentMap.value =
                                              mitDashboardController
                                                  .ouDashboardModel
                                                  .value
                                                  .data?[index]
                                                  .name ??
                                                  "";
                                          mitDashboardController
                                              .currentId.value =
                                              mitDashboardController
                                                  .ouDashboardModel
                                                  .value
                                                  .data?[index]
                                                  .id ??
                                                  0;
                                        } else {}
                                      },
                                      childDelegate:
                                      ListWheelChildBuilderDelegate(
                                        childCount:
                                        mitDashboardController
                                            .ouDashboardModel
                                            .value
                                            .data
                                            ?.length ??
                                            0,
                                        builder: (context, index) {
                                          bool isSelected = index ==
                                              mitDashboardController
                                                  .currentIndex.value;
                                          var item =
                                          mitDashboardController
                                              .ouDashboardModel
                                              .value
                                              .data?[index];

                                          return GestureDetector(
                                            onTap: () {
                                              // if (mitDashboardController
                                              //         .currentStep
                                              //         .value ==
                                              //     0) {
                                              //   mitDashboardController
                                              //       .onItemTapped(
                                              //     index,
                                              //     item?.id ?? 0,
                                              //     item?.name ?? '',
                                              //   );
                                              // } else {}
                                            },
                                            child: Container(
                                              height: 36.dp,
                                              padding:
                                              const EdgeInsets
                                                  .symmetric(
                                                  horizontal: 8),
                                              margin: const EdgeInsets
                                                  .symmetric(
                                                  vertical: 8),
                                              decoration:
                                              BoxDecoration(
                                                color: isSelected
                                                    ? AppColors
                                                    .containerBgColor
                                                    : AppColors.white,
                                                borderRadius:
                                                BorderRadius
                                                    .circular(10),
                                              ),
                                              child: Center(
                                                child: Table(
                                                  children: [
                                                    TableRow(
                                                        children: [
                                                          Align(
                                                            alignment:
                                                            Alignment
                                                                .topLeft,
                                                            child:
                                                            AppText(
                                                              text: item?.name ??
                                                                  '',
                                                              fontFamily:
                                                              AppString.aBeeZeeFont,
                                                              fontSize:
                                                              18.dp,
                                                              textAlign:
                                                              TextAlign.left,
                                                              overflow:
                                                              TextOverflow.ellipsis,
                                                              maxLines:
                                                              1,
                                                              fontWeight: isSelected
                                                                  ? FontWeight.w700
                                                                  : FontWeight.w400,
                                                              color: isSelected
                                                                  ? AppColors.bottomTextColor
                                                                  : AppColors.black4TextColor,
                                                            ),
                                                          ),
                                                          Center(
                                                            child:
                                                            AppText(
                                                              text:
                                                              '${item?.totalUsers ?? 0}',
                                                              fontFamily:
                                                              AppString.aBeeZeeFont,
                                                              fontSize:
                                                              18.dp,
                                                              textAlign:
                                                              TextAlign.center,
                                                              overflow:
                                                              TextOverflow.ellipsis,
                                                              maxLines:
                                                              1,
                                                              fontWeight: isSelected
                                                                  ? FontWeight.w700
                                                                  : FontWeight.w400,
                                                              color: isSelected
                                                                  ? AppColors.bottomTextColor
                                                                  : AppColors.black4TextColor,
                                                            ),
                                                          ),
                                                          Align(
                                                            alignment:
                                                            Alignment
                                                                .topRight,
                                                            child:
                                                            AppText(
                                                              text:
                                                              '${item?.totalExecutions ?? 0}',
                                                              fontFamily:
                                                              AppString.aBeeZeeFont,
                                                              fontSize:
                                                              18.dp,
                                                              textAlign:
                                                              TextAlign.right,
                                                              overflow:
                                                              TextOverflow.ellipsis,
                                                              maxLines:
                                                              1,
                                                              fontWeight: isSelected
                                                                  ? FontWeight.w700
                                                                  : FontWeight.w400,
                                                              color: isSelected
                                                                  ? AppColors.bottomTextColor
                                                                  : AppColors.black4TextColor,
                                                            ),
                                                          ),
                                                        ])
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
    var appString = AppString(); // Create an instance

    if (regionName == appString.global) {
      return IconsAsset.global2;
    } else if (regionName == appString.inswa) {
      return IconsAsset.inswa;
    } else if (regionName == appString.afr) {
      return IconsAsset.afr;
    } else if (regionName == appString.naou) {
      return IconsAsset.naou;
    } else if (regionName == appString.latam) {
      return IconsAsset.latam;
    } else if (regionName == appString.eme) {
      return IconsAsset.eme;
    } else if (regionName == appString.asp) {
      return IconsAsset.asp;
    } else if (regionName == appString.jsk) {
      return IconsAsset.jsk;
    } else if (regionName == appString.gcm) {
      return IconsAsset.gcm;
    } else if (regionName == appString.eur) {
      return IconsAsset.eur;
    } else {
      return IconsAsset.global2;
    }
  }

  Color getRegionColor(String regionName) {
    var appString = AppString(); // Create an instance

    if (regionName == appString.inswa) {
      return AppColors.inswa;
    } else if (regionName == appString.afr) {
      return AppColors.afr;
    } else if (regionName == appString.naou) {
      return AppColors.naou;
    } else if (regionName == appString.latam) {
      return AppColors.latam;
    } else if (regionName == appString.eme) {
      return AppColors.eme;
    } else if (regionName == appString.asp) {
      return AppColors.asp;
    } else if (regionName == appString.jsk) {
      return Colors.transparent;
    } else if (regionName == appString.gcm) {
      return AppColors.gcm;
    } else if (regionName == appString.eur) {
      return AppColors.eur;
    } else {
      return Colors.transparent;
    }
  }

// String getRegionImage(String regionName) {
//   var appString = AppString(); // Create an instance of AppString
//
//   switch (regionName) {
//     case appString.global:
//       return IconsAsset.global2;
//     case "INSWA":
//       return IconsAsset.inswa;
//
//     case "AFR":
//       return IconsAsset.afr;
//
//     case "NAOU":
//       return IconsAsset.naou;
//
//     case "LATAM":
//       return IconsAsset.latam;
//
//     case "EME":
//       return IconsAsset.eme;
//
//     case "ASP":
//       return IconsAsset.asp;
//
//     case "JSK":
//       return IconsAsset.jsk;
//
//     case "GCM":
//       return IconsAsset.gcm;
//
//     case "EUR":
//       return IconsAsset.eur;
//
//     default:
//       return IconsAsset.global2;
//
//   }
// }
}
