import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/summary_screen.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';

import '../../../helper/shared_preference.dart';
import '../../../widgets/loading_widget.dart';

class CongratulationsScreen extends StatefulWidget {
  const CongratulationsScreen({super.key});

  @override
  State<CongratulationsScreen> createState() => _CongratulationsScreenState();
}

class _CongratulationsScreenState extends State<CongratulationsScreen> {
  final MitController mitController = Get.put(MitController());

  final MitController mitControllerView = Get.find();

  apiCall() async {
    await mitController.teamMemberService(
        rlID: AppSharedPreference.getRoleId ?? -1);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
    // Future.delayed(const Duration(seconds: 5),() => Get.offAll( const BottomNavigationScreenN()),);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Obx(
      () => mitController.isChannelLoading.value
          ? loadingWidget()
          : SafeArea(
              child: Stack(
                children: [
                  // Background bubbles
                  const Positioned(
                    top: -30,
                    left: -30,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.red,
                    ),
                  ),
                  const Positioned(
                    top: -20,
                    right: -30,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.amber,
                    ),
                  ),
                  const Positioned(
                    top: 100,
                    left: -40,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Color.fromRGBO(106, 201, 206, 1),
                    ),
                  ),
                  const Positioned(
                    bottom: 550,
                    right: -40,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Color.fromRGBO(106, 201, 206, 1),
                    ),
                  ),
                  // New CircleAvatar at the top center
                  const Positioned(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: EdgeInsets.only(top: 38.0),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: Color.fromRGBO(215, 184, 91, 1),
                        ),
                      ),
                    ),
                  ),
                  // Content
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: MediaQuery.sizeOf(context).height / 4),
                        Text(
                          "Congratulations",
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            fontFamily: AppString.fontFamilyPacifico,
                            foreground: Paint()
                              ..shader = const LinearGradient(
                                colors: [
                                  Color.fromRGBO(244, 0, 0, 1),
                                  Color.fromRGBO(245, 77, 0, 1),
                                  Color.fromRGBO(230, 130, 46, 1),
                                  Color.fromRGBO(106, 201, 206, 1),
                                ],
                              ).createShader(
                                const Rect.fromLTWH(0.0, 0.0, 300.0, 70.0),
                              ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const CenteredText(),
                        const SizedBox(height: 40),
                        const AppText(
                          text: "Meet your teammates.",
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: ListView.builder(
                            itemCount: mitController
                                .teamMemberModel.value.teamMembers?.length,
                            itemBuilder: (context, index) {
                              return _TeammateTile(
                                name: mitController.teamMemberModel.value
                                        .teamMembers?[index].name ??
                                    "",
                                imageUrl: mitController.teamMemberModel.value
                                        .teamMembers?[index].profileImage ??
                                    '',
                                // color: Colors.red,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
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
    super.key,
    required this.name,
    // required this.color,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          // backgroundColor: color,
          child: Image.network(imageUrl),
        ),
        const SizedBox(
          width: 8,
        ),
        Text(name),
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
              fontSize: 18,
            ),
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFFB2DFDB), Color(0xFF00796B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ).createShader(bounds),
              child: Text(
                "MARK",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppString.fontFamilyPacifico,
                  foreground: Paint()
                    ..shader = const LinearGradient(
                      colors: [
                        Color.fromRGBO(244, 0, 0, 1),
                        Color.fromRGBO(245, 77, 0, 1),
                        Color.fromRGBO(230, 130, 46, 1),
                        Color.fromRGBO(106, 201, 206, 1),
                      ],
                    ).createShader(
                      const Rect.fromLTWH(1000, 1000.0, 1000.0, 1000.0),
                    ),
                ),
              ),
            ),
            const AppText(
              text: ' Team.',
              fontSize: 18,
            ),
          ],
        ),
      ),
    );
  }
}
