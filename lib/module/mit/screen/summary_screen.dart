import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../helper/shared_preference.dart';
import '../../../utils/navigation/navigation.dart';
import '../../bottom_navigation_bar/bottom_navigation_screen.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  final MitController mitController = Get.put(MitController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    mitController.getRole();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        toolbarHeight: 90,
        titleSpacing: 12,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                QrImageView(
                  padding: EdgeInsets.zero,
                  foregroundColor: AppColors.primaryColor1,
                  data: (AppSharedPreference.getUserId ?? 0).toString(),
                  version: QrVersions.auto,
                  size: 44,
                ),
                const AppText(
                  text: 'click to enlarge',
                  fontSize: 6,
                  fontWeight: FontWeight.w400,
                  color: AppColors.lightTextColor,
                  fontFamily: AppString.tcccFontFamilyName,
                ),
              ],
            ),
            // Image.asset('assets/qr_code.png', width: 50, height: 50),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: 'Black Marvin',
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: AppColors.redColor,
                  ),
                  AppText(
                    text: 'Team : INSWA-UP-LKO-001356',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.lightTextColor,
                  ),
                ],
              ),
            ),
            Badge.count(
              count: 1,
              child: CircleAvatar(
                backgroundColor: AppColors.orangeColor.withOpacity(0.5),
                backgroundImage: const AssetImage('assets/icons/person.png'),
                // Replace with actual image asset
                radius: 20,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(
            thickness: 0.5,
          ),
          // Stats Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.0, vertical: 4),
            child: Row(
              children: [
                // Live MITS
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.groups_outlined,
                              color: Colors.red, size: 30),
                          SizedBox(width: 8),
                          Column(
                            children: [
                              AppText(
                                text: 'Live MITS',
                                color: AppColors.redColor,
                                fontSize: 10,
                              ),
                              AppText(
                                text: '4,324',
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppString.tcccFontFamilyName,
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.group_outlined,
                              color: Colors.red, size: 30),
                          SizedBox(width: 8),
                          Column(
                            children: [
                              AppText(
                                text: 'Total MITS',
                                color: AppColors.redColor,
                                fontSize: 10,
                              ),
                              AppText(
                                text: '4,324',
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppString.tcccFontFamilyName,
                              ),
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                // Total Execution
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.settings,
                              color: AppColors.tealColor, size: 35),
                          SizedBox(width: 8),
                          Column(
                            children: [
                              AppText(
                                text: 'Total Execution',
                                color: AppColors.tealColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                              AppText(
                                text: '4,324',
                                fontSize: 28,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppString.tcccFontFamilyName,
                              ),
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(thickness: 0.5),

          // Team Members Section
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.orangeColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: 'Team members',
                  color: AppColors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 16),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TeamMemberAvatar(name: 'Arthur'),
                    TeamMemberAvatar(name: 'Colleen'),
                    TeamMemberAvatar(name: 'Esther'),
                    TeamMemberAvatar(name: 'Edffs'),
                  ],
                ),
              ],
            ),
          ),
          const Divider(thickness: 0.5),

          Center(
              child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/icons/vertical_lines.png'),
          )),
          // Orders History Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: AppText(
              text: 'Orders history',
              fontSize: 20,
              fontWeight: FontWeight.w400,
              fontFamily: AppString.tcccFontFamilyName,
            ),
          ),

          // Order Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const OrderItem(
                  title: 'Sandeep supermarket grocery shop',
                  channel: 'ABCD',
                  status: 'In progress',
                  statusColor: AppColors.orangeColorLight,
                ),
                OrderItem(
                  title: 'Manish super shop',
                  channel: 'ABCD',
                  status: 'Complete',
                  statusColor: AppColors.greenDarkColor,
                ),
              ],
            ),
          ),
          SizedBox(height: 80),
        ],
      ),
      floatingActionButton: SizedBox(
        width: MediaQuery.sizeOf(context).width / 2.3,
        child: Padding(
          padding: EdgeInsets.only(bottom: 60.dp),
          child: ElevatedButton(
            onPressed: () {
              Get.toNamed(
                Routes.createOrderScreen,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF0000),
              // Bright red color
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
                  text: 'Create order',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
      // bottomNavigationBar: BottomNavigationScreen(
      //   initialTabIndex: 2,
      //   showAlternateScreen: mitController.roleId.value,
      // ),
    );
  }
}

class TeamMemberAvatar extends StatelessWidget {
  final String name;

  const TeamMemberAvatar({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 20,
          // backgroundColor: Colors.white,
          child: CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage('assets/icons/person.png'),
            // child: Icon(Icons.person)
          ),
        ),
        const SizedBox(height: 4),
        AppText(
          text: name,
          color: AppColors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}

class OrderItem extends StatelessWidget {
  final String title;
  final String channel;
  final String status;
  final Color statusColor;

  const OrderItem({
    super.key,
    required this.title,
    required this.channel,
    required this.status,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: status == 'Complete'
              ? AppColors.orderCardColorF1
              : AppColors.orderCardColorF2,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                AppText(
                  text: 'AFR',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ],
            ),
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
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            AppText(
              text: 'Channel : $channel',
              color: AppColors.textHintColorLight,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            const SizedBox(height: 16),
            Center(
              child: const AppText(
                text: 'Edit now',
                color: AppColors.redColor,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
