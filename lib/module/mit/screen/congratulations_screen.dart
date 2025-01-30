import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/bottom_navigation_bar/bottom_navigation_screen.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/summary_screen.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';

import '../../../helper/shared_preference.dart';
import '../../../utils/app_colors.dart';
import '../../../widgets/loading_widget.dart';

class CongratulationsScreen extends StatefulWidget {
  const CongratulationsScreen({super.key});

  @override
  State<CongratulationsScreen> createState() => _CongratulationsScreenState();
}

class _CongratulationsScreenState extends State<CongratulationsScreen> {
  bool _isMounted = false;
  final MitController mitController = Get.find();

  apiCall() async {
    await mitController
        .teamMemberService(rlID: AppSharedPreference.getRlId.toString())
        .then((value) {
      if (_isMounted) {
        navigateToBottom();
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _isMounted = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
  }

  @override
  void dispose() {
    _isMounted = false;
    super.dispose();
  }

  navigateToBottom() async {
    await Future.delayed(const Duration(seconds: 4));
    if (_isMounted) {
      Get.offNamed(Routes.bottomNavigationScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Obx(
      () => mitController.isChannelLoading.value
          ? loadingWidget()
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Background bubbles
                    // const Positioned(
                    //   top: -30,
                    //   left: -30,
                    //   child: CircleAvatar(
                    //     radius: 50,
                    //     backgroundColor: Colors.red,
                    //   ),
                    // ),
                    // const Positioned(
                    //   top: -20,
                    //   right: -30,
                    //   child: CircleAvatar(
                    //     radius: 40,
                    //     backgroundColor: Colors.amber,
                    //   ),
                    // ),
                    // const Positioned(
                    //   top: 100,
                    //   left: -40,
                    //   child: CircleAvatar(
                    //     radius: 40,
                    //     backgroundColor: Color.fromRGBO(106, 201, 206, 1),
                    //   ),
                    // ),
                    // const Positioned(
                    //   bottom: 550,
                    //   right: -40,
                    //   child: CircleAvatar(
                    //     radius: 50,
                    //     backgroundColor: Color.fromRGBO(106, 201, 206, 1),
                    //   ),
                    // ),
                    // // New CircleAvatar at the top center
                    // const Positioned(
                    //   child: Align(
                    //     alignment: Alignment.topCenter,
                    //     child: Padding(
                    //       padding: EdgeInsets.only(top: 38.0),
                    //       child: CircleAvatar(
                    //         radius: 30,
                    //         backgroundColor: Color.fromRGBO(215, 184, 91, 1),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // Content
                    SizedBox(height: MediaQuery.sizeOf(context).height / 4),
                    Center(
                      child: GradientText(
                        gradientWidthFactor: 0.8,
                        'Perfect',
                        gradient: LinearGradient(
                          colors: AppColors.textGlobalGradient,
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        // gradientWidthFactor: 0.9,
                        style: TextStyle(
                          fontSize: 30.dp,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppString.ambridgeRegular,
                        ),
                      ),
                    ),
                    // AppText(
                    // text:   "Congratulations",
                    //     fontSize: 36,
                    //     fontWeight: FontWeight.bold,
                    //     fontFamily: AppString.ambridgeRegular,
                    // ),
                    const SizedBox(height: 16),
                    const CenteredText(),
                    const SizedBox(height: 40),
                    const Center(
                      child: AppText(
                        text: "Meet your teammates.",
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: Obx(() {
                        final teamMembers =
                            mitController.teamMemberModel.value.teamMembers;
                        if (teamMembers == null || teamMembers.isEmpty) {
                          return const SizedBox();
                        }
                        return ListView.builder(
                          itemCount: teamMembers?.length ?? 0,
                          itemBuilder: (context, index) {
                            final member = teamMembers[index];
                            return _TeammateTile(
                              name: member.name ?? "",
                              imageUrl: member.profileImage ?? "",
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
    ));
  }
}

class _TeammateTile extends StatelessWidget {
  final String name;

  // final Color color;
  final String imageUrl;

  const _TeammateTile({
    required this.name,
    // required this.color,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            roundNetworkCacheImgWidget(
              imageUrl: imageUrl,
              height: 30.dp,
              width: 30.dp,
            ),
            const SizedBox(width: 8),
            SizedBox(
                width: MediaQuery.sizeOf(context).width / 3,
                child: AppText(text: name)),
          ],
        ),
        const SizedBox(height: 4),
      ],
    );
  }
}

class CenteredText extends StatelessWidget {
  const CenteredText({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const AppText(
              text: "You've successfully joined the ",
              fontSize: 20,
            ),
            GradientText(
              'MARK',
              gradient: LinearGradient(
                colors: AppColors.textGlobalGradient,
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              gradientWidthFactor: 0.8,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                fontFamily: AppString.tcccFontFamilyName,
              ),
            ),
            // ShaderMask(
            //   shaderCallback: (bounds) => const LinearGradient(
            //     colors: [Color(0xFFB2DFDB), Color(0xFF00796B)],
            //     begin: Alignment.topLeft,
            //     end: Alignment.bottomRight,
            //   ).createShader(bounds),
            //   child: Text(
            //     "MARK",
            //     style: TextStyle(
            //       fontSize: 20,
            //       fontWeight: FontWeight.w600,
            //       fontFamily: AppString.fontFamilyPacifico,
            //       foreground: Paint()
            //         ..shader = const LinearGradient(
            //           colors: [
            //             Color.fromRGBO(244, 0, 0, 1),
            //             Color.fromRGBO(245, 77, 0, 1),
            //             Color.fromRGBO(230, 130, 46, 1),
            //             Color.fromRGBO(106, 201, 206, 1),
            //           ],
            //         ).createShader(
            //           const Rect.fromLTWH(1000, 1000.0, 1000.0, 1000.0),
            //         ),
            //     ),
            //   ),
            // ),
            const AppText(
              text: ' Team.',
              fontSize: 20,
            ),
          ],
        ),
      ),
    );
  }
}
