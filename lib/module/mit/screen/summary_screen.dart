import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/create_order_screen.dart';
import 'package:mark_app/module/mit/widget/large_qr_code.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/random_color.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../helper/shared_preference.dart';
import '../../../widgets/network_cache_image_widget.dart';
import 'package:flutter/services.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/camera_module/controller/camera_controller.dart';
import 'package:mark_app/module/connect_hub/connect_hub_screen.dart';
import 'package:mark_app/module/executions/screen/executions_screen.dart';
import 'package:mark_app/module/home/home_screen.dart';
import 'package:mark_app/module/camera_module/screen/face_detect_camera_screen.dart';
import 'package:mark_app/module/mit_dashboard/mit_dashboard_screen.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../home/controller/home_controller.dart';
import '../../home/widget/menu_option_widget.dart';
import 'mit_task_form_screen.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  final MitController mitController = Get.find();
  final HomeController homeController = Get.find();

  bool isConnectedToInternet = false;
  final ScrollController _scrollController = ScrollController();

  apiCall() async {
    mitController.currentPage.value = 1;
    await mitController.getOrdersHistoryService(pageNo: mitController.currentPage.value);
    // isConnectedToInternet = await CheckInternetConnection().internetAvailable();
    // setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await apiCall();

      if (mounted) {
        setState(() {});
      }
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent &&
        mitController.orderHistoryModel.value.data?.nextPageUrl != null &&
        !mitController.isLoadingMore.value) {
      mitController.isLoadingMore.value = true;

      mitController.getOrdersHistoryService(pageNo: mitController.currentPage.value + 1).then((_) {
        if (mitController.orderHistoryModel.value.data?.nextPageUrl != null) {
          mitController.currentPage.value += 1;
        }
        mitController.isLoadingMore.value = false;
      }).catchError((_) {
        mitController.isLoadingMore.value = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: false,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: AppSharedPreference.getUserName ?? '',
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: AppColors.redColor,
                ),
                Obx(
                  () => mitController.orderHistoryLoading.value
                      ? const SizedBox()
                      : AppText(
                          text:
                              'Team : ${mitController.orderHistoryModel.value.teamCode ?? ''}',
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: AppColors.lightTextColor,
                        ),
                ),
                // ),
              ],
            ),
            leading: Row(
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        enLargeQr();
                      },
                      child: QrImageView(
                        padding: EdgeInsets.zero,
                        dataModuleStyle: const QrDataModuleStyle(
                          dataModuleShape: QrDataModuleShape.square,
                          color: AppColors.primaryColor1,
                        ),
                        eyeStyle: const QrEyeStyle(
                          eyeShape: QrEyeShape.square,
                          color: AppColors.primaryColor1,
                        ),
                        data: (AppSharedPreference.getUserId ?? 0).toString(),
                        version: QrVersions.auto,
                        size: 44,
                      ),
                    ),
                    const Center(
                      child: AppText(
                        text: 'click to enlarge',
                        fontSize: 4,
                        fontWeight: FontWeight.w400,
                        color: AppColors.lightTextColor,
                        fontFamily: AppString.tcccFontFamilyName,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),

      body: Obx(
        () => mitController.orderHistoryLoading.value
            ? loadingWidget()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(thickness: 0.5),
                  // Stats Section
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18.0, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Column(
                        //   children: [
                        //     const AppText(
                        //       text: 'Active users',
                        //       color: AppColors.redColor,
                        //       fontSize: 8,
                        //     ),
                        //     AppText(
                        //       text: mitController.orderHistoryModel.value.activeUser.toString() == 'null'
                        //           ? ''
                        //           : mitController.orderHistoryModel.value.activeUser.toString(),
                        //       fontSize: 16,
                        //       fontWeight: FontWeight.w600,
                        //       fontFamily: AppString.tcccFontFamilyName,
                        //     ),
                        //   ],
                        // ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            // Custom Paint for Open Circle
                            CustomPaint(
                              size: const Size(
                                  90, 90), // Adjust the size as needed
                              painter: OpenCirclePainter(
                                borderColor:
                                    AppColors.red, // Set the border color
                                strokeWidth:
                                    2.0, // Adjust the stroke width as needed
                              ),
                            ),
                            // Content inside the circle
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  text: mitController.orderHistoryModel.value
                                              .activeUser
                                              .toString() ==
                                          'null'
                                      ? ''
                                      : mitController
                                          .orderHistoryModel.value.activeUser
                                          .toString(),
                                  fontSize: 16.dp,
                                  fontWeight: FontWeight.w600,
                                ),
                                AppText(
                                  textAlign: TextAlign.center,
                                  text: 'OUTLETS\nCovered',
                                  fontSize: 9.dp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppString.tcccFontFamilyName,
                                  color: AppColors.redColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            // Custom Paint for Open Circle
                            CustomPaint(
                              size: const Size(
                                  90, 90), // Adjust the size as needed
                              painter: OpenCirclePainter(
                                borderColor: AppColors.dashboardColor,
                                // Set the border color
                                strokeWidth:
                                    2.0, // Adjust the stroke width as needed
                              ),
                            ),
                            // Content inside the circle
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  text: mitController
                                              .orderHistoryModel.value.noOfTeams
                                              .toString() ==
                                          'null'
                                      ? ''
                                      : mitController
                                          .orderHistoryModel.value.noOfTeams
                                          .toString(),
                                  fontSize: 16.dp,
                                  fontWeight: FontWeight.w600,
                                ),
                                AppText(
                                  textAlign: TextAlign.center,
                                  text: 'TASKS\nCompleted',
                                  fontSize: 9.dp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppString.tcccFontFamilyName,
                                  color: AppColors.dashboardColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            // Custom Paint for Open Circle
                            CustomPaint(
                              size: const Size(
                                  90, 90), // Adjust the size as needed
                              painter: OpenCirclePainter(
                                borderColor: AppColors.orangeColor,
                                // Set the border color
                                strokeWidth:
                                    2.0, // Adjust the stroke width as needed
                              ),
                            ),
                            // Content inside the circle
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  text: mitController.orderHistoryModel.value
                                              .totalExecutions
                                              .toString() ==
                                          'null'
                                      ? ''
                                      : mitController.orderHistoryModel.value
                                          .totalExecutions
                                          .toString(),
                                  fontSize: 16.dp,
                                  fontWeight: FontWeight.w600,
                                ),
                                AppText(
                                  textAlign: TextAlign.center,
                                  text: 'EXECUTIONS\nAchieved',
                                  fontSize: 9.dp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppString.tcccFontFamilyName,
                                  color: AppColors.orangeColor,
                                ),
                              ],
                            ),
                          ],
                        ),

                        // Column(
                        //   children: [
                        //     const AppText(
                        //       text: 'Active users',
                        //       color: AppColors.redColor,
                        //       fontSize: 8,
                        //     ),
                        //     AppText(
                        //       text: mitController
                        //                   .orderHistoryModel.value.activeUser
                        //                   .toString() ==
                        //               'null'
                        //           ? ''
                        //           : mitController
                        //               .orderHistoryModel.value.activeUser
                        //               .toString(),
                        //       fontSize: 16,
                        //       fontWeight: FontWeight.w600,
                        //       fontFamily: AppString.tcccFontFamilyName,
                        //     ),
                        //   ],
                        // ),
                        // Column(
                        //   children: [
                        //     const AppText(
                        //       text: 'Total teams',
                        //       color: AppColors.redColor,
                        //       fontSize: 8,
                        //     ),
                        //     AppText(
                        //       text: mitController
                        //                   .orderHistoryModel.value.noOfTeams
                        //                   .toString() ==
                        //               'null'
                        //           ? ''
                        //           : mitController
                        //               .orderHistoryModel.value.noOfTeams
                        //               .toString(),
                        //       fontSize: 16,
                        //       fontWeight: FontWeight.w600,
                        //       fontFamily: AppString.tcccFontFamilyName,
                        //     ),
                        //   ],
                        // ),
                        // // Active users
                        // Expanded(
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Row(
                        //         children: [
                        //           const Icon(Icons.groups_outlined, color: Colors.red, size: 30),
                        //           const SizedBox(width: 8),
                        //           Column(
                        //             children: [
                        //               const AppText(
                        //                 text: 'Active users',
                        //                 color: AppColors.redColor,
                        //                 fontSize: 8,
                        //               ),
                        //               AppText(
                        //                 text: mitController.orderHistoryModel.value.activeUser.toString() == 'null'
                        //                     ? ''
                        //                     : mitController.orderHistoryModel.value.activeUser.toString(),
                        //                 fontSize: 16,
                        //                 fontWeight: FontWeight.w600,
                        //                 fontFamily: AppString.tcccFontFamilyName,
                        //               ),
                        //             ],
                        //           )
                        //         ],
                        //       ),
                        //       const SizedBox(height: 16),
                        //       Row(
                        //         children: [
                        //           const Icon(Icons.group_outlined, color: Colors.red, size: 30),
                        //           const SizedBox(width: 8),
                        //           Column(
                        //             children: [
                        //               const AppText(
                        //                 text: 'Total teams',
                        //                 color: AppColors.redColor,
                        //                 fontSize: 8,
                        //               ),
                        //               AppText(
                        //                 text: mitController.orderHistoryModel.value.noOfTeams.toString() == 'null'
                        //                     ? ''
                        //                     : mitController.orderHistoryModel.value.noOfTeams.toString(),
                        //                 fontSize: 16,
                        //                 fontWeight: FontWeight.w600,
                        //                 fontFamily: AppString.tcccFontFamilyName,
                        //               ),
                        //             ],
                        //           )
                        //         ],
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // // Total Execution
                        // Expanded(
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Row(
                        //         children: [
                        //           const Icon(Icons.settings, color: AppColors.tealColor, size: 35),
                        //           const SizedBox(width: 8),
                        //           Column(
                        //             children: [
                        //               const AppText(
                        //                 text: 'Total Execution',
                        //                 color: AppColors.tealColor,
                        //                 fontSize: 10,
                        //                 fontWeight: FontWeight.w600,
                        //               ),
                        //               AppText(
                        //                 text: mitController.orderHistoryModel.value.totalExecutions.toString() == 'null'
                        //                     ? ''
                        //                     : mitController.orderHistoryModel.value.totalExecutions.toString(),
                        //                 fontSize: 26,
                        //                 fontWeight: FontWeight.w600,
                        //                 fontFamily: AppString.tcccFontFamilyName,
                        //               ),
                        //             ],
                        //           )
                        //         ],
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                  const Divider(thickness: 0.5),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const AppText(
                          text: 'Team members',
                          // color: AppColors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        Row(
                          children: [
                            AppText(
                              text: 'Exit Team',
                              // color: AppColors.white,
                              fontSize: 12.dp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.red,
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              Icons.logout,
                              color: AppColors.red,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Team Members Section
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    // Padding for inner content
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // const SizedBox(height: 20),
                        Obx(() {
                          final teamMembers =
                              mitController.orderHistoryModel.value.teamMembers;
                          if (teamMembers == null || teamMembers.isEmpty) {
                            return SizedBox(
                              width: MediaQuery.sizeOf(context).width,
                              child: Center(
                                child: AppText(
                                  text: 'No Data Found',
                                  color: AppColors.white,
                                ),
                              ),
                            );
                          }

                          return SizedBox(
                            height: 100,
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.horizontal,
                              itemCount: teamMembers.length ?? 5,
                              itemBuilder: (context, index) {
                                final member = teamMembers[index];
                                return TeamMemberAvatar(
                                    name: member.name ?? "",
                                    imageUrl: member.profileImage,
                                    color: getRandomColorForIndex(index, [
                                      AppColors.red,
                                      AppColors.orangeColorLight,
                                      AppColors.secondaryColor,
                                      AppColors.dashboardColor,
                                    ]));
                              },
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  const Divider(thickness: 0.5),

                  // Center(
                  //     child: Padding(
                  //       padding: const EdgeInsets.all(8.0),
                  //       child: Image.asset('assets/icons/vertical_lines.png'),
                  //     )),
                  // Orders History Section
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: AppText(
                      text: 'Summary',
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      fontFamily: AppString.tcccFontFamilyName,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Order Items
                  Expanded(
                    child: (mitController.orderHistoryModel.value.data?.data ??
                                [])
                            .isEmpty
                        ? const Center(
                            child: AppText(
                              text: 'No Order Found',
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppString.tcccFontFamilyName,
                            ),
                          )
                        : ListView.builder(
                      controller: _scrollController,

                      shrinkWrap: true,
                      itemCount: (mitController.orderHistoryModel.value.data?.data?.length ?? 0) +
                          (mitController.isLoadingMore.value ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index == mitController.orderHistoryModel.value.data?.data?.length) {
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 200.dp),
                                  child: Center(
                                    child: loadingWidget(),
                                  ),
                                );
                              }
                              var data = mitController
                                  .orderHistoryModel.value.data?.data?[index];
                              return OrderItem(
                                isConnectedToInternet: isConnectedToInternet,
                                onTap: () async {
                                  // !await CheckInternetConnection().internetAvailable()
                                  //     ? AppSnackBar.showSnackBar(
                                  //         message: 'Please Connect with Internet', title: 'Internet Connection')
                                  //     : AppSnackBar.showSnackBar(
                                  //         message: 'This feature is under development',
                                  //         title: 'Coming soon!!',
                                  //         backgroundColor: AppColors.secondaryColor,
                                  //       );
                                  Get.to(
                                    () => TaskFormScreen(
                                      isEdit: true,
                                      id: mitController.orderHistoryModel.value
                                              .data?.data?[index].id
                                              .toString() ??
                                          '',
                                    ),
                                  );
                                },
                                title: data?.outletName ?? '',
                                channel: data?.channelName ?? '',
                                ouName: data?.ouName ?? '',
                                status: 'Completed',
                                bgColor: getRandomColorForIndex(index, [
                                  AppColors.orderCardColorF1,
                                  AppColors.orderCardColorF2,
                                ]),
                                statusColor: getRandomColorForIndex(index, [
                                  AppColors.orangeColorLight,
                                  AppColors.greenDarkColor,
                                ]),
                              );
                            },
                            padding: const EdgeInsets.all(16),
                          ),
                  ),

                  const SizedBox(height: 80),
                ],
              ),
      ),
      floatingActionButton: SizedBox(
        width: MediaQuery.sizeOf(context).width / 2.6,
        child: Padding(
          padding: EdgeInsets.only(bottom: 60.dp),
          child: ElevatedButton(
            onPressed: () {
              mitController.clearCons();
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: AppColors.lightShadeGreyColor,
                builder: (context) => const CreateOrderScreen(
                  isEdit: false,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF0000),
              // Bright red colo
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0, // Flat design
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(Icons.add, size: 20),
                const SizedBox(width: 4), // Space between icon and text
                AppText(
                  text: 'Add new',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
      // bottomNavigationBar: BottomNavigationScreenN(
      //   initialTabIndex: 2,
      //   showAlternateScreen: mitController.roleId.value,
      // ),
    );
  }
}

class TeamMemberAvatar extends StatelessWidget {
  final String name;
  final String? imageUrl;
  final Color? color;

  const TeamMemberAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: color ?? AppColors.red,
        // borderRadius: BorderRadius.circular(10),
      ),
      width: 100,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            roundNetworkCacheImgWidget(
              imageUrl: imageUrl ?? '',
              height: 35.dp,
              width: 35.dp,
              errorWidget: (p0, p1, p2) => SizedBox(
                height: 35.dp,
                width: 35.dp,
                child: Image.asset('assets/icons/person.png'),
              ),
            ),
            const SizedBox(height: 4),
            AppText(
              overflow: TextOverflow.ellipsis,
              text: name,
              color: AppColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}

class OrderItem extends StatelessWidget {
  final String title;
  final String ouName;
  final String channel;
  final String status;
  final Color statusColor;
  final Color bgColor;
  final bool isConnectedToInternet;
  final void Function()? onTap;

  const OrderItem({
    super.key,
    required this.title,
    required this.channel,
    required this.status,
    required this.statusColor,
    required this.bgColor,
    required this.ouName,
    required this.onTap,
    required this.isConnectedToInternet,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row(
            //   children: [
            //     AppText(
            //       text: ouName,
            //       fontWeight: FontWeight.w400,
            //       fontSize: 14,
            //     ),
            //   ],
            // ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: AppText(
                    text: title,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textHintColor,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  status.toUpperCase(),
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            // AppText(
            //   text: channel,
            //   color: AppColors.textHintColorLight,
            //   fontSize: 14,
            //   fontWeight: FontWeight.w400,
            // ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    AppText(
                      text: 'Tasks:',
                      fontSize: 13.dp,
                      fontWeight: FontWeight.w400,
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width / 2.3,
                      height: MediaQuery.sizeOf(context).height * 0.03,
                      child: ListView.builder(
                        padding: EdgeInsets.only(left: 8),
                        scrollDirection: Axis.horizontal,
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          bool? isCompleted;
                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isCompleted ?? false
                                    ? AppColors.greenDarkColor
                                    : AppColors.containerShadesColor),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Icon(
                                Icons.check_rounded,
                                color: AppColors.white,
                                size: 19,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                Center(
                  child: GestureDetector(
                    onTap: onTap,
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColors.red),
                          borderRadius: BorderRadius.circular(5)),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Row(
                          children: [
                            Icon(
                              Icons.edit,
                              color: AppColors.redColor,
                            ),
                            AppText(
                              text: ' Edit ',
                              color: AppColors.redColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 12.dp,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
