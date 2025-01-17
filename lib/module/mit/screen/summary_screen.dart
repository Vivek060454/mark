import 'package:flutter/material.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../helper/shared_preference.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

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
                  foregroundColor: AppColors.redColor,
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
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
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
              borderRadius: BorderRadius.circular(12),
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
              children:  [
                OrderItem(
                  title: 'Sandeep supermarket grocery',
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
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'MARK'),
          BottomNavigationBarItem(
              icon: Icon(Icons.assignment), label: 'Execution'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Connect'),
        ],
        currentIndex: 2,
      ),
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
            AppText(
              text: title,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textHintColor,
            ),
            const SizedBox(height: 4),
            AppText(
              text: 'Channel : $channel',
              color: AppColors.textHintColorLight,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                 text:  'Edit now',
                    color: AppColors.redColor,
                    fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
                Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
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
