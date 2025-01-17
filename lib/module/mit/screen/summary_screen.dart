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
                child: const Icon(Icons.person),
                // Replace with actual image asset
                radius: 20,
              ),
            ),
          ],
        ),
      ),
      body: Column(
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
          const Divider(
            thickness: 0.5,
          ),

          // Team Members Section
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.orangeColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                text:   'Team members',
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

          // Orders History Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Orders history',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Order Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                OrderItem(
                  title: 'Sandeep supermarket grocery',
                  channel: 'ABCD',
                  status: 'In progress',
                  statusColor: Colors.orange,
                ),
                SizedBox(height: 16),
                OrderItem(
                  title: 'Manish super shop',
                  channel: 'ABCD',
                  status: 'Complete',
                  statusColor: Colors.green,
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
          radius: 25,
          backgroundColor: Colors.white,
          child: CircleAvatar(
            radius: 23,
            backgroundImage: AssetImage('assets/avatar.png'),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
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
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: status == 'Complete'
            ? Colors.green.withOpacity(0.1)
            : Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'AFR',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Channel : $channel',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Edit now',
                style: TextStyle(
                  color: Colors.red[600],
                  fontWeight: FontWeight.bold,
                ),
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
    );
  }
}
