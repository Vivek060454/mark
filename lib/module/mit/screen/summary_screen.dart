import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/create_order_screen.dart';
import 'package:mark_app/module/mit/screen/mit_task_form_screen_v2.dart';
import 'package:mark_app/module/mit/widget/exit_team_bottom_sheet.dart';
import 'package:mark_app/module/mit/widget/large_qr_code.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/random_color.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../../helper/shared_preference.dart';
import '../../../widgets/network_cache_image_widget.dart';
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
  late TutorialCoachMark tutorialCoachMark;
  final GlobalKey _qrButtonKey = GlobalKey();
  final GlobalKey _teamMembersKey = GlobalKey();
  final GlobalKey _ordersKey = GlobalKey();
  final GlobalKey _addNewKey = GlobalKey();

  apiCall() async {
    mitController.currentPage.value = 1;
    await mitController.getOrdersHistoryService(
        pageNo: mitController.currentPage.value);
    // isConnectedToInternet = await CheckInternetConnection().internetAvailable();
    // setState(() {});
  }

  bool isNewUser = AppSharedPreference.getTutorialDone ?? false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await apiCall();

      if (mounted) {
        setState(() {});
      }
      if (!isNewUser) {
        Future.delayed(const Duration(milliseconds: 300), showTutorial);
      }
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    TutorialHelper.dispose(); // Dispose tutorial when leaving screen
    _scrollController.dispose();
    super.dispose();
  }

  Future<bool> _onWillPop() async {
    TutorialHelper.dispose(); // Close tutorial before popping
    return true; // Allow back navigation
  }

  void showTutorial() {
    final targets = TutorialHelper.createTargets(
      qrButtonKey: _qrButtonKey,
      teamMembersKey: _teamMembersKey,
      ordersKey: _ordersKey,
      addNewKey: _addNewKey,
      qrData: AppSharedPreference.getRlId ?? '',
    );

    TutorialHelper.showTutorial(context, targets);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent &&
        mitController.orderHistoryModel.value.data?.nextPageUrl != null &&
        !mitController.isLoadingMore.value) {
      mitController.isLoadingMore.value = true;

      mitController
          .getOrdersHistoryService(pageNo: mitController.currentPage.value + 1)
          .then((_) {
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
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) => _onWillPop(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          toolbarHeight: 70.dp,
          // Ensure height is applied
          elevation: 0,
          actions: const [MenuOption(fromMyMark: true,)],
          centerTitle: false,
          backgroundColor: AppColors.white,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min, // Prevent stretching
            children: [
              AppText(
                text: AppSharedPreference.getUserName ?? '',
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: AppColors.redColor,
              ),
              const SizedBox(height: 4), // Added spacing for better visibility
              Obx(
                () => mitController.orderHistoryLoading.value
                    ? const SizedBox()
                    : AppText(
                        text:
                            '${AppString().teamS} ${mitController.orderHistoryModel.value.teamCode ?? ''}',
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: AppColors.lightTextColor,
                      ),
              ),
            ],
          ),
          // centerTitle: true,
          leading: Padding(
            padding: const EdgeInsets.only(left: 18.0),
            child: GestureDetector(
              onTap: () {
                enLargeQr(); // Show full-screen QR
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  QrImageView(
                    key: _qrButtonKey,
                    padding: EdgeInsets.zero,
                    dataModuleStyle: const QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: AppColors.primaryColor1,
                    ),
                    eyeStyle: const QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: AppColors.primaryColor1,
                    ),
                    data: AppSharedPreference.getRlId ?? '',
                    version: QrVersions.auto,
                    size:
                        37.dp, // Slightly larger QR code for better visibility
                  ),
                  // SizedBox(height: 1.dp), // Added spacing
                  FittedBox(
                    fit: BoxFit.fitWidth,
                    child: AppText(
                      text: AppString().clickToEnlarge,
                      fontSize: 12.dp,
                      // Slightly bigger text
                      fontWeight: FontWeight.w600,
                      color: AppColors.lightTextColor,
                      fontFamily: AppString.tcccFontFamilyName,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        body:  GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Obx(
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
                                                  .outletCovers
                                                  .toString() ==
                                              'null'
                                          ? '0'
                                          : mitController.orderHistoryModel.value
                                              .outletCovers
                                              .toString(),
                                      fontSize: 16.dp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    AppText(
                                      textAlign: TextAlign.center,
                                      text: AppString().outlets,
                                      fontSize: 9.dp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: AppString.tcccFontFamilyName,
                                      color: AppColors.redColor,
                                    ),
                                    AppText(
                                      textAlign: TextAlign.center,
                                      text: AppString().covered,
                                      fontSize: 9.dp,
                                      fontWeight: FontWeight.w400,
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
                                      text: mitController.orderHistoryModel.value
                                                  .taskCompleted
                                                  .toString() ==
                                              'null'
                                          ? '0'
                                          : mitController.orderHistoryModel.value
                                              .taskCompleted
                                              .toString(),
                                      fontSize: 16.dp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    AppText(
                                      textAlign: TextAlign.center,
                                      text: AppString().tasks,
                                      fontSize: 9.dp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: AppString.tcccFontFamilyName,
                                      color: AppColors.dashboardColor,
                                    ),
                                    AppText(
                                      textAlign: TextAlign.center,
                                      text: AppString().completed,
                                      fontSize: 9.dp,
                                      fontWeight: FontWeight.w400,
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
                                                  .executionAchieved
                                                  .toString() ==
                                              'null'
                                          ? '0'
                                          : mitController.orderHistoryModel.value
                                              .executionAchieved
                                              .toString(),
                                      fontSize: 16.dp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    AppText(
                                      textAlign: TextAlign.center,
                                      text: AppString().executionsCaps,
                                      fontSize: 9.dp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: AppString.tcccFontFamilyName,
                                      color: AppColors.orangeColor,
                                    ),
                                    AppText(
                                      textAlign: TextAlign.center,
                                      text: AppString().achieved,
                                      fontSize: 9.dp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppString.tcccFontFamilyName,
                                      color: AppColors.orangeColor,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Divider(thickness: 0.5),
                      Column(
                        key: _teamMembersKey,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText(
                                  text: AppString().teamMembers,
                                  // color: AppColors.white,
                                  fontSize: 16.dp,
                                  fontWeight: FontWeight.w600,
                                ),
                                if (AppSharedPreference.getRoleId != 2)
                                  MyRippleEffectWidget(
                                    onTap: () {
                                      showExitTeamBottomSheet(context, () async {
                                        AppSharedPreference.clearRlIdKey();
                                        mitController.getRole();
                                        Get.forceAppUpdate();
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        AppText(
                                          text: AppString().exitTeam,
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
                                  final teamMembers = mitController
                                      .orderHistoryModel.value.teamMembers;
                                  if (teamMembers == null ||
                                      teamMembers.isEmpty) {
                                    return SizedBox(
                                      width: MediaQuery.sizeOf(context).width,
                                      child: Center(
                                        child: AppText(
                                          text: AppString().noDataFound,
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
                                      itemCount: teamMembers.length ?? 0,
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
                        ],
                      ),

                      const Divider(
                        thickness: 0.5,
                      ),

                      // Center(
                      //     child: Padding(
                      //       padding: const EdgeInsets.all(8.0),
                      //       child: Image.asset('assets/icons/vertical_lines.png'),
                      //     )),
                      // Orders History Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: AppText(
                          key: _ordersKey,
                          text: AppString().summary,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppString.tcccFontFamilyName,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Order Items
                      Expanded(
                        child: (mitController
                                        .orderHistoryModel.value.data?.data ??
                                    [])
                                .isEmpty
                            ? Center(
                                child: AppText(
                                  text: AppString().noOrderFound,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppString.tcccFontFamilyName,
                                ),
                              )
                            : ListView.builder(
                                controller: _scrollController,
                                shrinkWrap: true,
                                itemCount: (mitController.orderHistoryModel.value
                                            .data?.data?.length ??
                                        0) +
                                    (mitController.isLoadingMore.value ? 1 : 0),
                                itemBuilder: (context, index) {
                                  if (index ==
                                      mitController.orderHistoryModel.value.data
                                          ?.data?.length) {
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
                                    onDelete: () async {
                                      String id = data?.id.toString() ?? '';
                                      await mitController.deleteOutlet(id: id);
                                    },
                                    isConnectedToInternet: isConnectedToInternet,
                                    onTap: () async {
                                      // print("submitted ${data?.submittedAnswerFlag}");
                                      mitController.checkAndClearRlData();
                                      if ((AppSharedPreference.getRlId ?? '')
                                          .isNotEmpty) {
                                        Get.to(
                                          () => TaskFormScreenV2(
                                            submittedAns:
                                                data?.submittedAnswerFlag ??
                                                    <int>[],
                                            isEdit: true,
                                            id: mitController.orderHistoryModel
                                                    .value.data?.data?[index].id
                                                    .toString() ??
                                                '',
                                          ),
                                        );
                                      }
                                    },
                                    title: data?.outletName ?? '',
                                    channel: data?.channelName ?? '',
                                    ouName: data?.ouName ?? '',
                                    status:
                                        (data?.submittedAnswerFlag.toString() ??
                                                    '')
                                                .contains('1')
                                            ? AppString().completedCaps
                                            : AppString().inProgress,
                                    bgColor:
                                        (data?.submittedAnswerFlag.toString() ??
                                                    '')
                                                .contains('1')
                                            ? AppColors.orderCardColorF2
                                            : AppColors.orderCardColorF1,
                                    statusColor:
                                        (data?.submittedAnswerFlag.toString() ??
                                                    '')
                                                .contains('1')
                                            ? AppColors.green
                                            : AppColors.redGradient1,
                                    submittedAnswerFlag:
                                        data?.submittedAnswerFlag ?? <int>[],
                                  );
                                },
                                padding: const EdgeInsets.all(16),
                              ),
                      ),
                       SizedBox(height: 100.dp),
                    ],
                  ),
          ),
        ),
        floatingActionButton: SizedBox(
          width: MediaQuery.sizeOf(context).width / 2.7,
          child: Padding(
            padding: EdgeInsets.only(bottom: 90.dp),
            child: ElevatedButton(
              key: _addNewKey,
              onPressed: () {
                mitController.clearCons();
                mitController.checkAndClearRlData();
                if ((AppSharedPreference.getRlId ?? '').isNotEmpty) {
                  showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) => ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                          child: Container(
                            // height: MediaQuery.of(context).size.height * 0.7,
                            decoration: BoxDecoration(
                              color: AppColors.lightShadeGreyColor,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.black.withOpacity(0.2),
                                  spreadRadius: 1,
                                  blurRadius: 8,
                                  offset: const Offset(0, -1),
                                ),
                              ],
                            ),
                            child: const CreateOrderScreen(
                              isEdit: false,
                            ),
                          )));
                }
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
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.add, size: 20),
                  const SizedBox(width: 4), // Space between icon and text
                  AppText(
                    text: AppString().addNew,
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
      ),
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
        padding: const EdgeInsets.all(7.0),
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
              fontSize: 16.dp,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}

class TeamMemberAvatarForTutorial extends StatelessWidget {
  final String? imageUrl;

  const TeamMemberAvatarForTutorial({
    super.key,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: CircleAvatar(
        radius: 35.dp / 2, // Half of height/width for proper circular shape
        backgroundColor: Colors.transparent, // Optional: remove any background
        child: ClipOval(
          child: roundNetworkCacheImgWidget(
            imageUrl: imageUrl ?? '',
            height: 35.dp,
            width: 35.dp,
            fit: BoxFit.cover,
            // Ensures the image fills the circle
            errorWidget: (context, url, error) => Image.asset(
              'assets/icons/person.png',
              fit: BoxFit.cover, // Ensures it fills the circular area
              height: 35.dp,
              width: 35.dp,
            ),
          ),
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
  final Function() onDelete;
  final List<int>? submittedAnswerFlag;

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
    this.submittedAnswerFlag,
    required this.onDelete,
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
                    color: AppColors.blackTextColor,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                AppText(
                  text: status.toUpperCase(),
                  color: statusColor,
                  fontWeight: FontWeight.bold,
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
                AppText(
                  text: AppString().tasksWithColon,
                  fontSize: 13.dp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width / 2.5,
                  height: MediaQuery.sizeOf(context).height * 0.025,
                  child: ListView.builder(
                    padding: const EdgeInsets.only(left: 8),
                    scrollDirection: Axis.horizontal,
                    itemCount: submittedAnswerFlag?.length ?? 0,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: submittedAnswerFlag?[index] == 1
                                ? AppColors.greenDarkColor
                                : AppColors.containerShadesColor),
                        child: Padding(
                          padding: const EdgeInsets.all(0.0),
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
                // if (status.toUpperCase() != 'COMPLETED')
                Center(
                  child: GestureDetector(
                    onTap: onTap,
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColors.red, width: 2),
                          borderRadius: BorderRadius.circular(5)),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.edit,
                              color: AppColors.redColor,
                            ),
                            AppText(
                              text: AppString().editWithSpace,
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
                const SizedBox(width: 12),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Get.defaultDialog(
                        contentPadding: const EdgeInsets.all(18),
                        title: AppString().confirmation,
                        middleText: AppString().deleteConfirmation,
                        confirmTextColor: Colors.white,
                        cancelTextColor: Colors.black,
                        actions: [
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.red),
                              onPressed: () {
                                onDelete(); // Call the delete function if user confirms
                                Get.back(); // Close the dialog
                              },
                              child: AppText(
                                  text: AppString().yes,
                                  color: AppColors.white)),
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width / 5,
                          ),
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.grey),
                              onPressed: () {
                                Get.back(); // Close the dialog
                              },
                              child: AppText(
                                text: AppString().no,
                                color: AppColors.white,
                              ))
                        ],
                      );
                    },
                    child: const Icon(
                      Icons.delete,
                      color: AppColors.redColor,
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class OpenCirclePainter extends CustomPainter {
  final Color borderColor;
  final double strokeWidth;

  OpenCirclePainter({required this.borderColor, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    // Define the circle's bounds
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    // Draw an arc (open circle)
    canvas.drawArc(
      rect,
      2.4, // Start angle (in radians)
      3 * 3.14 / 2, // Sweep angle (3/4th of a circle)
      false, // Use center (false for an open arc)
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TutorialHelper {
  static TutorialCoachMark? _activeTutorial;

  static void dispose() {
    _activeTutorial?.finish();
    _activeTutorial = null;
  }

  static void showTutorial(BuildContext context, List<TargetFocus> targets) {
    _activeTutorial = TutorialCoachMark(
      targets: targets,
      pulseEnable: false,
      hideSkip: true,
      // skipWidget: Container(
      //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      //   child: const AppText(
      //     'Skip',
      //     style: TextStyle(
      //       color: Colors.grey,
      //       fontSize: 16,
      //       fontWeight: FontWeight.w500,
      //     ),
      //   ),
      // ),
      // skipStyle: const TextStyle(color: Colors.grey),
      colorShadow: Colors.black54,
      paddingFocus: 10,
      opacityShadow: 0.8,
      onFinish: () {
        AppSharedPreference.setTutorialDone(true);

        if (kDebugMode) {
          print("Tutorial finished");
        }
        _activeTutorial = null;
      },
      onClickTarget: (target) {
        if (kDebugMode) {
          print('${target.identify} clicked');
        }
      },
      onSkip: () {
        AppSharedPreference.setTutorialDone(true);

        if (kDebugMode) {
          print("Tutorial skipped");
        }
        _activeTutorial = null;

        return true;
      },
    )..show(context: context);
  }

  static List<TargetFocus> createTargets({
    required GlobalKey qrButtonKey,
    required GlobalKey teamMembersKey,
    required GlobalKey ordersKey,
    required GlobalKey addNewKey,
    required String qrData,
  }) {
    return [
      TargetFocus(
        identify: "qr",
        keyTarget: qrButtonKey,
        alignSkip: Alignment.bottomRight,
        radius: 8,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: EdgeInsets.all(12.dp),
                margin: EdgeInsets.all(8.dp),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: AppString().oneByFour,
                      color: AppColors.blackTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                    const SizedBox(height: 8),
                    AppText(
                      text: AppString().joinNow,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Source Sans Pro',
                    ),
                    const SizedBox(height: 12),
                    QrImageView(
                      padding: EdgeInsets.zero,
                      dataModuleStyle: const QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: AppColors.primaryColor1,
                      ),
                      eyeStyle: const QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: AppColors.primaryColor1,
                      ),
                      data: '',
                      version: QrVersions.auto,
                      size: 60,
                    ),
                    const SizedBox(height: 12),
                    AppText(
                      text: AppSharedPreference.getRoleId == 2
                          ? AppString().showQrcodeToTeamMembers
                          : AppString().barcodeToTeamMembers,
                      color: AppColors.unselectedTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Source Sans Pro',
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            controller.skip();
                          },
                          child: AppText(
                            text: AppString().skip,
                            color: AppColors.blackTextColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width / 10,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            controller.next();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.red,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: AppText(
                            text: AppString().next,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      TargetFocus(
        identify: "team",
        keyTarget: teamMembersKey,
        alignSkip: Alignment.bottomRight,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) {
              // return _buildStandardTooltip(
              //   stepNumber: "2/4",
              //   title: "Team Members",
              //   description: "Your team members....",
              //   controller: controller,
              // );
              return Padding(
                padding: EdgeInsets.only(top: 10.dp),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.all(12.dp),
                  margin: EdgeInsets.all(8.dp),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: AppString().twoByFour,
                        color: AppColors.blackTextColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      const SizedBox(height: 8),
                      AppText(
                        text: AppString().teamMembers,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Source Sans Pro',
                      ),
                      SizedBox(
                        height: 90,
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          scrollDirection: Axis.horizontal,
                          itemCount: 4,
                          itemBuilder: (context, index) {
                            return const TeamMemberAvatarForTutorial(
                                imageUrl: '');
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      AppText(
                        text: AppString().yourTeamMembers,
                        color: AppColors.unselectedTextColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Source Sans Pro',
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Spacer(),
                          TextButton(
                            onPressed: () {
                              controller.skip();
                            },
                            child: AppText(
                              text: AppString().skip,
                              color: AppColors.blackTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width / 10,
                          ),
                          ElevatedButton(
                            onPressed: () {
                              controller.next();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.red,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: AppText(
                              text: AppString().next,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      TargetFocus(
        identify: "order",
        keyTarget: ordersKey,
        alignSkip: Alignment.bottomRight,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) {
              return Padding(
                padding: EdgeInsets.only(top: 40.dp),
                child: _buildStandardTooltip(
                    stepNumber: AppString().threeByFour,
                    title: AppString().yourActivitySummary,
                    description: AppString().orderDescription,
                    controller: controller,
                    context: context),
              );
            },
          ),
        ],
      ),
      TargetFocus(
        identify: "add",
        keyTarget: addNewKey,
        alignSkip: Alignment.topRight,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 48.0),
                child: _buildStandardTooltip(
                  stepNumber: AppString().fourByFour,
                  title: AppString().addNew,
                  description: AppString().addNewOutlet,
                  controller: controller,
                  isLast: true,
                  context: context,
                ),
              );
            },
          ),
        ],
      ),
    ];
  }

  static Widget _buildStandardTooltip({
    required String stepNumber,
    required String title,
    required String description,
    required TutorialCoachMarkController controller,
    bool isLast = false,
    required BuildContext context,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(12.dp),
      margin: EdgeInsets.all(8.dp),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: stepNumber,
            color: AppColors.blackTextColor,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          const SizedBox(height: 8),
          AppText(
            text: title,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            fontFamily: 'Source Sans Pro',
          ),
          const SizedBox(height: 8),
          AppText(
            text: description,
            color: AppColors.unselectedTextColor,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontFamily: 'Source Sans Pro',
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Spacer(),
              TextButton(
                onPressed: () {
                  controller.skip();
                },
                child: AppText(
                  text: AppString().skip,
                  color: AppColors.blackTextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width / 10,
              ),
              ElevatedButton(
                onPressed: () {
                  if (isLast) {
                    controller.next();
                  } else {
                    controller.next();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: AppText(
                  text: isLast ? AppString().finish : AppString().next,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
