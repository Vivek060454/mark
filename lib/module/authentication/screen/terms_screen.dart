import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/loading_widget.dart';

class TermsScreen extends StatefulWidget {
  const TermsScreen({super.key});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  final ProfileController profileController = Get.find();
  String? args;

  @override
  void initState() {
    super.initState();
    args = Get.arguments;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
          child: Obx(
            () => profileController.privacyLoading.value
                ? SizedBox(
                    height: MediaQuery.of(context).size.height / 2.4,
                    child: loadingWidget(),
                  )
                // : (mitController.channelDataModel.value.data ?? []).isEmpty
                //     ? SizedBox(
                //         height: MediaQuery.of(context).size.height / 2.4,
                //         child: Center(
                //           child: AppText(
                //             text: 'No Data Found...',
                //             fontWeight: FontWeight.w400,
                //             fontSize: 17.dp,
                //             textAlign: TextAlign.center,
                //             letterSpacing: 0.5,
                //           ),
                //         ),
                //       )
                : ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.75,
                    ),
                    child: IntrinsicHeight(
                      child: Container(
                        decoration: const BoxDecoration(
                          color: AppColors.lightShadeGreyColor,
                          // borderRadius: BorderRadius.only(
                          //     topLeft: Radius.circular(30), topRight: Radius.circular(30))
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: SingleChildScrollView(
                            child: Html(
                              shrinkWrap: true,
                              data: args == 'terms'
                                  ? profileController.privacyModel.value.termsAndConditions
                                  : profileController.privacyModel.value.policyAndPrivacy,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
